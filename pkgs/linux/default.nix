{
  lib,
  fetchFromGitHub,
  buildLinux,
  ...
}@args:

let
  inherit (lib) versions;

  kernelVersion = "7.3.8";
  vendorVersion = "valve1";
  hash = "sha256-wgQmIy7J/Y2ySFJabYvWoKUkNbq6SAcKGWNVh16W0Ws=";
in
buildLinux (
  args
  // rec {
    version = "${kernelVersion}-${vendorVersion}";

    # branchVersion needs to be x.y
    extraMeta.branch = versions.majorMinor version;

    structuredExtraConfig = with lib.kernel; {
      #
      # From the downstream packaging
      # -----------------------------
      #

      # Jovian: renamed from _INTEL_
      # https://github.com/Jovian-Experiments/linux/commit/e31b20c2f0c2e561e7b1bf671fe38bd5d83a496f
      SND_SOC_SOF_IPC4 = yes;

      SND_SOC_SOF_AMD_ACP7X = module;
      SND_SOC_AMD_ACP7X = module;

      AMD_HALO_LED = module;
      VIDEO_AMD_ISP4_CAPTURE = module;

      # Enable Steam Deck MFD driver, replaces Jupiter ACPI platform driver (CONFIG_JUPITER)
      MFD_STEAMDECK = module;
      EXTCON_STEAMDECK = module;
      LEDS_STEAMDECK = module;
      SENSORS_STEAMDECK = module;

      # Enable support for AMDGPU color calibration features
      DRM_AMD_COLOR_STEAMDECK = yes;

      # Jovian: renamed
      # LENOVO_LEGOS_HID = module;
      HID_LENOVO_GO = module;
      HID_LENOVO_GO_S = module;

      ZOTAC_ZONE_HID = module;
      ZOTAC_ZONE_PLATFORM = module;

      HID_ASUS_ALLY = module;

      #enable OneXPlayer HID driver
      HID_OXP = module;

      # enable MSI Claw RGB controller driver
      HID_MSI = module;

      # PARAVIRT options have overhead, even on bare metal boots. They can cause
      # spinlocks to not be inlined as well. Either way, we don't intend to run this
      # kernel as a guest, so this also clears out a whole bunch of
      # virtualization-specific drivers.
      HYPERVISOR_GUEST = lib.mkForce no;

      # Build as module to experiment with toggling
      # Jovian: NixOS pulls it in as y always
      # TCG_TPM = module;

      # Per Colin at Quectel
      CFG80211_CERTIFICATION_ONUS = yes;
      ATH_REG_DYNAMIC_USER_REG_HINTS = yes;

      # Enable ath11k tracing for wifi debugging
      ATH11K_TRACING = yes;

      # Disable simple-framebuffer to fix logo regression
      SYSFB_SIMPLEFB = lib.mkForce no;
      DRM_EFIDRM = no;
      DRM_VESADRM = no;

      # Disable call depth tracking speculative execution vulnerability mitigation
      # Jovian: renamed
      MITIGATION_CALL_DEPTH_TRACKING = no;

      # Xbox GIP driver
      JOYSTICK_XBOX_GIP = module;
      JOYSTICK_XBOX_GIP_FF = yes;
      # Jovian: removed in 7.2
      # JOYSTICK_XBOX_GIP_LEDS = yes;

      # Disable drm panic screen
      DRM_PANIC = lib.mkForce no;

      # Enable Valve LEDs driver
      LEDS_VALVE = module;

      # Enable realtek dongle for Steam Frame
      RTW89_8922AU = module;

      # # Jovian: fix fallout from the vendor-set options
      DRM_HYPERV = lib.mkForce (option no);
      DRM_PANIC_SCREEN = lib.mkForce (option no);
      DRM_PANIC_SCREEN_QR_CODE = lib.mkForce (option no);
      HYPERV = lib.mkForce (option no);
      INTEL_TDX_GUEST = lib.mkForce (option no);
      KVM_GUEST = lib.mkForce (option no);
      MOUSE_PS2_VMMOUSE = lib.mkForce (option no);
      PARAVIRT_TIME_ACCOUNTING = lib.mkForce (option no);
      TDX_GUEST_DRIVER = lib.mkForce (option no);

      # Jovian: this probably shouldn't have been removed?
      STEAM_FF = yes;
    };

    src = fetchFromGitHub {
      owner = "Jovian-Experiments";
      repo = "linux";
      rev = version;
      inherit hash;

      # Sometimes the vendor doesn't update the EXTRAVERSION tag.
      # Let's fix it up in post.
      # ¯\_(ツ)_/¯
      # Also, `postPatch` on the kernel doesn't compose in `buildLinux`.
      # ¯\_(ツ)_/¯
      postFetch = ''
        (
        echo ":: Fixing-up EXTRAVERSION with actual tag"
        cd $out
        sed -i -e 's/^EXTRAVERSION =.*/EXTRAVERSION = -${vendorVersion}/g' Makefile
        )
      '';
    };
  }
  // (args.argsOverride or { })
)
