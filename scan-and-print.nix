{lib, pkgs, ...}:

{
  systemd.services.cups-browsed.wantedBy = lib.mkForce [ "cups.service" ];

  hardware.sane = {
      enable = true;
      extraBackends = [ pkgs.epkowa ];
  };

  services = {
    udev.packages = [ pkgs.hplipWithPlugin ];  
    avahi = {enable = true; nssmdns4 = true; openFirewall = true;};
    printing = {
      enable = true;
      startWhenNeeded = true;
      drivers = [ pkgs.hplipWithPlugin ];
    };
  };

  environment.systemPackages = [pkgs.kdePackages.skanpage];

  environment.etc."sane.d/epkowa.conf".text = ''
    usb 0x04b8 0x012d
  '';
  
}
