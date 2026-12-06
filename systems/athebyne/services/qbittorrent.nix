{ pkgs, ... }:

{
  services.qbittorrent = {
    enable = true;
    # ref: 5.3.1 required for reasons
    package = pkgs.pkgsUnstable.qbittorrent-nox;
    saveDir = "/data/torrents";
  };

  networking.firewall.allowedTCPPorts = [ 5555 ];
  networking.firewall.allowedUDPPorts = [ 5555 ];
}
