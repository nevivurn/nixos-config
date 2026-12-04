{
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      HostKey = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
      HostCertificate = "/etc/ssh/ssh_host_mldsa44_ed25519_key-cert.pub";
    };
    openFirewall = false;
  };
  networking.firewall.interfaces = {
    wg51.allowedTCPPorts = [ 22 ];
    wg52.allowedTCPPorts = [ 22 ];
  };
}
