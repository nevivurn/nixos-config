{
  lib,
  pkgs,
  inputs,
  ...
}:

# general nix config
{
  imports = [
    inputs.home-manager.nixosModules.home-manager
    inputs.impermanence.nixosModules.impermanence
  ];

  system.stateVersion = "26.11";
  system.nixos.tags = with inputs.self; [ sourceInfo.shortRev or sourceInfo.dirtyShortRev ];
  system.configurationRevision = with inputs.self; sourceInfo.rev or sourceInfo.dirtyRev or null;

  nixpkgs.config.allowUnfreePredicate = (
    pkg:
    builtins.elem (lib.getName pkg) [
      "7zz"
      "claude-code"
      "discord"
      "discord-unwrapped"
      "nvidia-x11"
      "nvidia-settings"
      "uasm"
    ]
  );

  nix.channel.enable = false;

  nix.settings = {
    extra-experimental-features = [
      "nix-command"
      "flakes"
    ];
    keep-outputs = true;
    trusted-users = [
      "root"
      "@wheel"
    ];
  };

  nixpkgs.overlays = [
    (final: prev: {
      pkgsUnstable = import inputs.nixpkgs-unstable {
        inherit (pkgs) config;
        system = pkgs.stdenv.hostPlatform.system;
        overlays = [ inputs.self.overlays.default ];
      };
    })
    inputs.self.overlays.default
  ];

  home-manager.sharedModules = [
    inputs.self.homeModules.default
  ];

  home-manager = {
    extraSpecialArgs = { inherit inputs; };
    useGlobalPkgs = true;
    useUserPackages = true;
  };

  # required for impermanence
  programs.fuse.userAllowOther = true;
}
