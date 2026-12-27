{pkgs, ...}:

{
  boot = {
    
    loader = {
      
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot";
      };
      
      limine = {
        enable = true;
        resolution = "2880x1800";
        secureBoot.enable = true;
        maxGenerations = 5;
      };
      
    };
    
    plymouth = {
      enable = true;
      theme = "mac-style";
      themePackages = [
        (pkgs.mac-style-plymouth.overrideAttrs (old: {
          postFixup = (old.postFixup or "") + ''
            # Skip the final animation only when handing off to GDM.
            sed -i "/^\\[boot-up\\]$/,/^$/s/^UseEndAnimation=true$/UseEndAnimation=false/" \
              "$out/share/plymouth/themes/mac-style/mac-style.plymouth"
          '';
        }))
      ];
    };

    kernelPackages = pkgs.linuxPackages_latest;
    kernelModules = [ "kvm-intel" "ntsync" ];
    kernelParams = [ "i915.force_probe=!7d55" "xe.force_probe=7d55" "quiet" ]; 

    initrd = {
      availableKernelModules = [ "xhci_pci" "nvme" "uas" "sd_mod" ];      
      kernelModules = [ "xe" ];
    };
    
  };
  
}
