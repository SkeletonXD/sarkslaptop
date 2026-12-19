{pkgs, ...}:

{
  services = {
    udisks2.enable = true;
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
    gnome.gnome-remote-desktop.enable = true;
  };

  systemd.services.gnome-remote-desktop.wantedBy = [
    "graphical.target"
  ];

  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (
        action.id == "org.gnome.displaymanager.displayfactory.manage-user-displays" &&
        subject.user == "gnome-remote-desktop" &&
        subject.system_unit == "gnome-remote-desktop.service"
      ) {
        return polkit.Result.YES;
      }
    });
  '';

  networking.firewall.allowedTCPPorts = [ 3389 ];

  programs = {
    xwayland.enable = true;
    dconf = {
      enable = true;
      profiles.user.databases = [{
        settings = {
          "org/gnome/desktop/privacy".usb-protection-level = "always";
        };
      }];
    };
  };

  environment.systemPackages = with pkgs.gnomeExtensions;  [
    pkgs.gnome-tweaks pkgs.geary pkgs.xdg-terminal-exec
    
    appindicator blur-my-shell burn-my-windows emoji-copy
    touchpad-gesture-customization media-controller runcat
    wack-sonoma-lockscreen gamemode-shell-extension
  ];

  
  environment.gnome.excludePackages = with pkgs; [   
    epiphany evince gnome-console gnome-maps
    gnome-software gnome-tour
  ];

}
