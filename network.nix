{lib, pkgs, ...}:

{
  systemd.services.wg-quick-zhurman.wantedBy = lib.mkForce [];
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
      trustedInterfaces = [ "wt0" ];
    };
  };

  programs.mtr.enable = true;
  services = {
    netbird.enable = true;
    openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        KbdInteractiveAuthentication = false;
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };
  };
  environment.systemPackages = [pkgs.netbird-ui];
}
