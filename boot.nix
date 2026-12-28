{pkgs, lib, ...}:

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
      enable = false;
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
    kernelModules = [ "kvm-intel" "ntsync" "xe" ];
    kernelParams = [ "i915.force_probe=!7d55" "xe.force_probe=7d55" "preempt=full" ]; 

    initrd = {
      availableKernelModules = [ "xhci_pci" "nvme" "uas" "sd_mod" ];
    };
    
  };
  boot.initrd.allowMissingModules = true;
  boot.kernelPatches = [
  {
    name = "xe-guc-media-wc";
    patch = builtins.toFile "xe-guc-media-wc.patch" (
      builtins.concatStringsSep "\n" [
        "--- a/drivers/gpu/drm/xe/xe_bo.c"
        "+++ b/drivers/gpu/drm/xe/xe_bo.c"
        "@@ -535,3 +535,4 @@"
        " \t\txe_assert(xe, bo->cpu_caching == 0);"
        "-\t\tcaching = ttm_uncached;"
        "+\t\tcaching = (bo->flags & XE_BO_FLAG_FORCE_WC) ?"
        "+\t\t\tttm_write_combined : ttm_uncached;"
        " \t}"
        "--- a/drivers/gpu/drm/xe/xe_guc.c"
        "+++ b/drivers/gpu/drm/xe/xe_guc.c"
        "@@ -1482,4 +1482,5 @@"
        " u32 xe_guc_bo_wa_flags(struct xe_gt *gt)"
        " {"
        "-\treturn XE_GT_WA(gt, 22016122933) ? XE_BO_FLAG_NEEDS_UC : 0;"
        "+\treturn XE_GT_WA(gt, 22016122933) ?"
        "+\t\t(XE_BO_FLAG_NEEDS_UC | XE_BO_FLAG_FORCE_WC) : 0;"
        " }"
        ""
      ]
    );
  }

  {
    name = "meteorlake-optimizations";
    patch = null;

    structuredExtraConfig = with lib.kernel; {
      # Оптимизация под локальный процессор
      X86_NATIVE_CPU = lib.mkForce yes;

      # Быстрая распаковка модулей
      MODULE_COMPRESS_XZ = lib.mkForce no;
      MODULE_COMPRESS_ZSTD = lib.mkForce yes;
    };
  }

  {
    name = "minimal-laptop-kernel";
    patch = null;

    structuredExtraConfig = with lib.kernel; let
      off = lib.mkForce no;
      optionalOff = lib.mkForce (option no);
    in {
      # AMD
      DRM_AMDGPU = off;
      DRM_RADEON = off;
      DRM_AMDGPU_CIK = optionalOff;
      DRM_AMDGPU_SI = optionalOff;
      DRM_AMDGPU_USERPTR = optionalOff;
      DRM_AMD_ACP = optionalOff;
      DRM_AMD_DC_FP = optionalOff;
      DRM_AMD_DC_SI = optionalOff;
      DRM_AMD_ISP = optionalOff;
      DRM_AMD_SECURE_DISPLAY = optionalOff;
      HSA_AMD = optionalOff;
      HSA_AMD_P2P = optionalOff;

      # NVIDIA
      DRM_NOUVEAU = off;
      DRM_NOUVEAU_SVM = optionalOff;

      # Intel GVT
      DRM_I915_GVT = optionalOff;
      DRM_I915_GVT_KVMGT = optionalOff;

      # Серверное оборудование
      INFINIBAND = off;
      INFINIBAND_IPOIB = optionalOff;
      INFINIBAND_IPOIB_CM = optionalOff;
      FUSION = off;
      SCSI_LOWLEVEL = off;
      SCSI_LOWLEVEL_PCMCIA = optionalOff;
      MEGARAID_NEWGEN = optionalOff;
      AIC79XX_DEBUG_ENABLE = optionalOff;
      AIC7XXX_DEBUG_ENABLE = optionalOff;
      AIC94XX_DEBUG = optionalOff;

      # Прочее
      CAN = off;
      HAMRADIO = optionalOff;
      ATM = off;
      ISDN = optionalOff;
      FIREWIRE = off;
    };
  }
];
  
}
