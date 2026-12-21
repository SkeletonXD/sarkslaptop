{...}:

{
  
  environment.persistence."/nix/persistent" = {
    hideMounts = true;
    directories = [
      "/var/lib"
      "/var/log"
      "/var/db"
      "/etc/NetworkManager"
      "/etc/secureboot"
    ];
    files = [
      "/etc/machine-id"
      "/etc/ssh/ssh_host_ed25519_key"
      "/etc/ssh/ssh_host_ed25519_key.pub"
      "/etc/ssh/ssh_host_rsa_key"
      "/etc/ssh/ssh_host_rsa_key.pub"
      "/etc/ssh/ssh_host_mldsa44_ed25519_key"
      "/etc/ssh/ssh_host_mldsa44_ed25519_key.pub"
    ];
  };
}
