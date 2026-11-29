# generic user-related settings
{ config, ... }:

{
  users.mutableUsers = false;

  users.users.nevivurn.openssh.authorizedKeys.keys = import ./authorized-keys.nix;

  security.sudo.enable = true;
  security.sudo.execWheelOnly = true;
  security.sudo.wheelNeedsPassword = false;

  security.polkit.enable = true;

  environment.sessionVariables.TZ = config.time.timeZone;
}
