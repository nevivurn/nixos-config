{
  inputs,
  modulesPath,
  ...
}:

{
  imports = [
    (inputs.self + "/nixos/modules/nix.nix")
    (inputs.self + "/nixos/modules/misc.nix")

    ./services/openssh.nix
  ];

  ## Image

  image.modules.iso = {
    imports = [ (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix") ];

    users.users.nixos.openssh.authorizedKeys.keys = import (
      inputs.self + "/nixos/modules/authorized-keys.nix"
    );
    home-manager.users.nixos = import ./home;
  };

  ## Basic config

  # Placeholders so the toplevel evaluates; the real boot setup comes from the image variant
  boot.loader.grub.enable = false;
  fileSystems."/" = {
    device = "none";
    fsType = "tmpfs";
  };

  nixpkgs.hostPlatform = "x86_64-linux";
  time.timeZone = "Etc/UTC";
}
