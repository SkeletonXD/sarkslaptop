{pkgs, ...}:

{
  systemd.services.NetworkManager-wait-online.enable = false;

  networking = {
    hostName = "sarkslaptop";
    nftables.enable = true;
    networkmanager.enable = true;
    nameservers = [ "1.1.1.1" "8.8.8.8" ];
    wg-quick.interfaces = {
       zhurman.configFile = "/nix/persistent/Zhurman.conf";
    };
    networkmanager.unmanaged = [
       "interface-name:zhurman"
    ];
    firewall = {
      enable = true;
      trustedInterfaces = [ "zhurman" "wt0" ];
      allowedTCPPorts = [ 25565 7777 2080 ];
      allowedUDPPorts = [ 51822 47584 2080 ];
    };
  };

  programs.mtr.enable = true;
  services = {
    netbird.enable = true;
    sshd.enable = true;
  };
  environment.systemPackages = [pkgs.netbird-ui];
}
