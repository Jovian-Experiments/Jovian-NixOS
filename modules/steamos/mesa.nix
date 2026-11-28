{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.jovian.steamos.enableVendorMesa = lib.mkOption {
    default = false;
    type = lib.types.bool;
    description = ''
      Enable SteamOS Mesa drivers. 

      These are only validated on a small subset of hardware,
      see [Valve's compatibility list](https://help.steampowered.com/en/faqs/view/65B4-2AA3-5F37-4227).
    '';
  };

  config = lib.mkIf (config.jovian.steamos.enableVendorMesa) {
    hardware.graphics = {
      package = pkgs.jovianPackages.mesa-radeonsi;
      package32 = pkgs.pkgsi686Linux.jovianPackages.mesa-radeonsi;
      extraPackages = [ (lib.hiPrio pkgs.jovianPackages.mesa-radv) ];
      extraPackages32 = [ (lib.hiPrio pkgs.pkgsi686Linux.jovianPackages.mesa-radv) ];
    };

    environment.etc."drirc".source =
      pkgs.jovianPackages.mesa-radv + "/share/drirc.d/00-radv-defaults.conf";
  };
}
