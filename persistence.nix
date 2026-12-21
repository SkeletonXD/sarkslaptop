{...}:

{
  
  environment.persistence."/nix/persistent" = {
    hideMounts = true;
    directories = [
      "/var/lib"
      "/var/log"
      "/var/db"
      "/etc/NetworkManager"
      "/etc/ssh"
      "/etc/secureboot"
    ];
    files = [
      "/etc/machine-id"
    ];
  };
}
