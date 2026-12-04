{
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      HostKey = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
      HostCertificate = "/etc/ssh/ssh_host_mldsa44_ed25519_key-cert.pub";
    };
    openFirewall = true;
  };

  environment.persistence = {
    "/persist".files = [
      "/etc/ssh/ssh_host_mldsa44_ed25519_key"
      "/etc/ssh/ssh_host_mldsa44_ed25519_key.pub"
      "/etc/ssh/ssh_host_mldsa44_ed25519_key-cert.pub"
    ];
  };
}
