{ pkgs, ... }:

{
  fonts.enableDefaultPackages = true;
  hardware.graphics.enable = true;

  programs.dconf.enable = true;
  services.dbus.packages = [ pkgs.gcr_3 ];

  xdg.portal.wlr.enable = true;
  xdg.portal.config.common.default = "*";

  services.pipewire.enable = true;
  services.pipewire.pulse.enable = true;

  # swaylock locks out otherwise
  security.pam.services.swaylock = { };

  hardware.bluetooth = {
    enable = true;
    settings = {
      General.Experimental = true;
    };
  };
}
