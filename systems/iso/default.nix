{
  inputs,
  modulesPath,
  ...
}:

{
  imports = [
    (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")

    (inputs.self + "/nixos/modules/nix.nix")
    (inputs.self + "/nixos/modules/misc.nix")

    ./services/openssh.nix
  ];

  ## Basic config

  nixpkgs.hostPlatform = "x86_64-linux";
  time.timeZone = "Asia/Seoul";

  ## Users

  users.users.nixos.openssh.authorizedKeys.keys = import (
    inputs.self + "/nixos/modules/authorized-keys.nix"
  );
  home-manager.users.nixos = import ./home;
}
