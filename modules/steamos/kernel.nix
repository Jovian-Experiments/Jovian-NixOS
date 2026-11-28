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

      These are only validated on a small subset of hardware,
      see [Valve's compatibility list](https://help.steampowered.com/en/faqs/view/65B4-2AA3-5F37-4227).
    '';
  };

  config = lib.mkIf (config.jovian.steamos.enableVendorKernel) {
    boot.kernelPackages = lib.mkDefault pkgs.jovianPackages.linuxPackages;

    # Ensures modules missing from the vendor kernel don't cause a generation build failure.
    jovian.workarounds.ignoreMissingKernelModules = lib.mkDefault true;
  };
}
