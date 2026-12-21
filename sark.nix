{pkgs, ...}:
{
  users.users.sark = {
    isNormalUser = true;
    shell = pkgs.fish;
    hashedPasswordFile = "/nix/persistent/secrets/sark";
    openssh.authorizedKeys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEu8GARqYQ9NiCuWrA8ObCnGLhVpiMj44t0+7AtBDlTe phone"
    ];
    extraGroups = [
      "wheel" "audio" "lp" "video" "scanner" "libvirtd" "input" "kvm" "render"
    ];
  };

  home-manager.users.sark = {...}: {    
    programs = {
      helix = {
        enable = true;
        defaultEditor = true;
        extraConfig = "theme=\"zed_onedark\"";
      };
    };
    home.stateVersion = "26.11";
  };
}
