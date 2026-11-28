{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.jovian.steamos.enableVendorKernel = lib.mkOption {
    default = false;
    type = lib.types.bool;
    description = ''
      Enable SteamOS kernel branch.

      These are only validated on a small subset of hardware, which is mostly handhelds,
      so enabling this on desktop systems is not recommended.
    '';
  };

  config = lib.mkIf (config.jovian.steamos.enableVendorKernel) {
    boot.kernelPackages = lib.mkDefault pkgs.jovianPackages.linuxPackages;

    # Ensures modules missing from the vendor kernel don't cause a generation build failure.
    jovian.workarounds.ignoreMissingKernelModules = lib.mkDefault true;
  };
}
