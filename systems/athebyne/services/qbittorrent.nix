{
  services.qbittorrent = {
    enable = true;
    saveDir = "/data/torrents";
  };

  networking.firewall.allowedTCPPorts = [ 5555 ];
  networking.firewall.allowedUDPPorts = [ 5555 ];
}
