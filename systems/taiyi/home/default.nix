{
  inputs,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    inputs.self.homeModules.sway
    ../../../private/systems/taiyi/home
  ];

  # We have a real GPU
  programs.mpv =
    let
      a4k_A = [
        "Anime4K_Clamp_Highlights.glsl"
        "Anime4K_Restore_CNN_VL.glsl"
        "Anime4K_Upscale_CNN_x2_VL.glsl"
        "Anime4K_AutoDownscalePre_x2.glsl"
        "Anime4K_AutoDownscalePre_x4.glsl"
        "Anime4K_Upscale_CNN_x2_M.glsl"
      ];
      a4k_B = [
        "Anime4K_Clamp_Highlights.glsl"
        "Anime4K_Restore_CNN_Soft_VL.glsl"
        "Anime4K_Upscale_CNN_x2_VL.glsl"
        "Anime4K_AutoDownscalePre_x2.glsl"
        "Anime4K_AutoDownscalePre_x4.glsl"
        "Anime4K_Upscale_CNN_x2_M.glsl"
      ];
      a4k_C = [
        "Anime4K_Clamp_Highlights.glsl"
        "Anime4K_Upscale_Denoise_CNN_x2_VL.glsl"
        "Anime4K_AutoDownscalePre_x2.glsl"
        "Anime4K_AutoDownscalePre_x4.glsl"
        "Anime4K_Upscale_CNN_x2_M.glsl"
      ];
      artcnnShaders = [
        "ArtCNN_C4F16.glsl"
        "KrigBilateral.glsl"
        "SSimDownscaler.glsl"
      ];
      ravuShaders = [
        "ravu-zoom-ar-r3.hook"
        "KrigBilateral.glsl"
      ];
      makeShader = shaders: lib.concatMapStringsSep ":" (s: "~~/shaders/${s}") shaders;
    in
    {
      config = {
        profile = "high-quality";
        vo = "gpu-next";
        gpu-api = "vulkan";

        deband = false;
        deband-iterations = 4;
        deband-threshold = 48;
        deband-range = 24;
        deband-grain = 16;

        dither-depth = "auto";
        dither = "fruit";

        scale = "ewa_lanczossharp";
        scale-antiring = 0.8;
        cscale = "ewa_lanczos";

        tone-mapping = "hable";
        hdr-compute-peak = true;
      };
      bindings = {
        "D" = "cycle deband";
        "CTRL+0" = ''no-osd change-list glsl-shaders clr ""; show-text "GLSL shaders cleared"'';

        "CTRL+1" =
          ''no-osd change-list glsl-shaders set "${makeShader a4k_A}"; show-text "Anime4K: Mode A"'';
        "CTRL+2" =
          ''no-osd change-list glsl-shaders set "${makeShader a4k_B}"; show-text "Anime4K: Mode B"'';
        "CTRL+3" =
          ''no-osd change-list glsl-shaders set "${makeShader a4k_C}"; show-text "Anime4K: Mode C"'';
        "CTRL+4" =
          ''no-osd change-list glsl-shaders set "${makeShader artcnnShaders}"; show-text "ArtCNN"'';
        "CTRL+5" = ''no-osd change-list glsl-shaders set "${makeShader ravuShaders}"; show-text "RAVU"'';
      };
    };

  xdg.configFile."mpv/shaders".source =
    let
      anime4k = pkgs.fetchzip {
        name = "Anime4K";
        url = "https://github.com/bloc97/Anime4K/releases/download/v4.0.1/Anime4K_v4.0.zip";
        hash = "sha256-9B6U+KEVlhUIIOrDauIN3aVUjZ/gQHjFArS4uf/BpaM=";
        stripRoot = false;
      };
      artcnn = pkgs.fetchFromGitHub {
        owner = "Artoriuz";
        repo = "ArtCNN";
        tag = "v1.6.2";
        hash = "sha256-/cNJj7ah2Jux8pWGngPEjdhKRG1JsPBmb6EsJnQCCAM=";
      };
      prescalers = pkgs.fetchFromGitHub {
        owner = "bjin";
        repo = "mpv-prescalers";
        rev = "b3f0a59d68f33b7162051ea5970a5169558f0ea2";
        hash = "sha256-KfCFU3fa8Fr5G5zVqKS35CJBzTYMY72kep8+Kd0YIu4=";
      };
      # Do I have *any* idea what I'm doing? Of course not.
      SSimDownscaler = pkgs.fetchgit {
        name = "SSimDownscaler";
        url = "https://gist.github.com/igv/36508af3ffc84410fe39761d6969be10";
        rev = "575d13567bbe3caa778310bd3b2a4c516c445039";
        hash = "sha256-1XtyEllDYCccTopQAmzX64crbCKA0e7seoagqyH7yxI=";
      };
      KrigBilateral = pkgs.fetchgit {
        name = "KrigBilateral";
        url = "https://gist.github.com/igv/a015fc885d5c22e6891820ad89555637";
        rev = "038064821c5f768dfc6c00261535018d5932cdd5";
        hash = "sha256-xBtbSxUyRb0kC3V+Ge/kKhtTUTCQv9MMDY6UakNrfCw=";
      };
    in
    pkgs.symlinkJoin {
      name = "mpv-shaders";
      paths = [
        anime4k
        "${artcnn}/GLSL"
        "${prescalers}/gather"
        SSimDownscaler
        KrigBilateral
      ];
    };

  programs.mcp = {
    enable = true;
    servers = {
      context7 = {
        command = lib.getExe pkgs.context7-mcp;
      };
    };
  };

  programs.codex = {
    enable = true;
    package = pkgs.pkgsUnstable.codex;
    enableMcpIntegration = true;

    context = ''
      For dependencies, use Nix
    '';

    settings = {
      model = "gpt-6.2-sol";
      model_reasoning_effort = "medium";

      approval_policy = "on-request";
      default_permissions = ":workspace";
      tui.alternate_screen = "never";
    };
    profiles = { };
  };

  home.persistence."/persist" = {
    directories = [ "games" ];
  };
  home.persistence."/persist/cache" = {
    directories = [ ".codex" ];
  };
}
