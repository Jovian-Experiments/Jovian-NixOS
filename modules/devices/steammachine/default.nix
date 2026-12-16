# Steam Machine-specific configurations
#
# jovian.devices.steammachine

{ config, lib, ... }:

let
  inherit (lib)
    mkIf
    mkOption
    types
    ;
  cfg = config.jovian.devices.steammachine;
in
{
  imports = [
    ./firmware.nix
    ./lightbar.nix
  ];

  options = {
    jovian.devices.steammachine = {
      enable = mkOption {
        type = types.bool;
        default = false;
        description = ''
          Whether to enable Steam Machine-specific configurations.
        '';
      };
    };
  };
  config = mkIf cfg.enable {
    jovian.hardware = {
      has.amd.gpu = true;
      valve.enable = true;
    };

    # from fremont-hw-support
    services.udev.extraRules = ''
      ACTION=="remove", GOTO="vlv_wobt_end"

      SUBSYSTEM=="usb", ATTR{idVendor}=="28de", ATTR{idProduct}=="1401", ATTR{power/wakeup}="enabled"

      LABEL="vlv_wobt_end"
    '';
  };
}
