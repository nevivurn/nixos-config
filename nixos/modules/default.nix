{ pkgs, inputs, ... }:

{
  imports = [
    ./boot.nix
    ./maintenance.nix
    ./misc.nix
    ./networking.nix
    ./nix.nix
    ./qbittorrent.nix
    ./users.nix

    inputs.home-manager.nixosModules.home-manager
    inputs.impermanence.nixosModules.impermanence
  ];

  system.stateVersion = "26.05";
  system.nixos.tags = with inputs.self; [ sourceInfo.shortRev or sourceInfo.dirtyShortRev ];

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
    extraSpecialArgs = {
      inherit inputs;
    };
    useGlobalPkgs = true;
    useUserPackages = true;
  };

  # required for impermanence
  programs.fuse.userAllowOther = true;

  # ref: https://github.com/NixOS/nixpkgs/pull/576390
  security.pki.caCertificateBlacklist = [
    # CVE-2026-111943
    "Comodo AAA Services root"
    # https://hg-edge.mozilla.org/projects/nss/rev/26d38a0c3fb81e7fb2acedbaf4c42dd21dce0517
    "emSign ECC Root CA - G3"
    # https://hg-edge.mozilla.org/projects/nss/rev/8159223c48ceeb1273a1915bca95a517294ab0e0
    "emSign Root CA - C1"
    "emSign ECC Root CA - C3"
  ];
}
