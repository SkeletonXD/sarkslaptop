{lib, pkgs, ...}:

{
  systemd.services = {
    waydroid-container.wantedBy = lib.mkForce [];
    libvirtd.wantedBy = lib.mkForce [];
    libvirt-guests.wantedBy = lib.mkForce [ "libvirtd.service" ];
  };

  virtualisation = {
    
    waydroid.enable = true;

    spiceUSBRedirection.enable = true;
    
    libvirtd = {
      enable = true;
      qemu = {
        package = pkgs.qemu_kvm;
        swtpm.enable = true;
      };
    };
    
  };
  
  services.spice-vdagentd.enable = true;
  programs.virt-manager.enable = true;

}
