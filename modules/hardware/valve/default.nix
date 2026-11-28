{ config, lib, ... }:
let
  cfg = config.jovian.hardware.valve;
in
{
  imports = [
    ./fan-control.nix
    ./sound.nix
  ];

  options = {
    jovian.hardware.valve.enable = lib.mkEnableOption "drivers and additional configuration specific to Valve hardware";
  };

  config = lib.mkIf cfg.enable {
    jovian.steamos = {
      enableVendorKernel = true;
      enableVendorMesa = true;
    };

    # These live here because they are not generally applicable to any AMD hardware,
    # and sched_hw_submission=4 has been known to cause issues on Polaris, which
    # Valve does not test on.
    boot.kernelParams = [
      # Valve says:
      # amdgpu.sched_hw_submission is set to 4 to avoid bubbles of lack-of work
      # with the default (2).
      # 4 is the maximum that is supported across RDNA2 + RDNA3.
      # Any more results in a hang at startup on RDNA3.
      "amdgpu.sched_hw_submission=4"

      # it currently causes black/white flashes when showing/hiding planes
      # https://github.com/Jovian-Experiments/jupiter-hw-support/commit/1a2776307a58d065c619d4d7350be6d5a202e991
      # Holo: amdgpu.dcdebugmask=0x40000 bit is set to disable the custom backlight
      # brightness curve support. Needed in order to
      # 1. Fix bug causing only 97% of brightness to be usable
      # 2. Allow the kernel to move closer to upstream
      # 3. Not break userspace currently expecting linear mapping
      # See
      # https://gitlab.steamos.cloud/holo-team/tasks/-/work_items/2237#note_358276
      "amdgpu.dcdebugmask=0x60000"
    ];

  };
}
