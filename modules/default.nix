{ lib, ... }:
{
  imports = [
    ./decky-loader.nix
    ./devices
    ./jovian
    ./hardware
    ./steam
    ./steamos
  ];

  assertions =
    let
      currentVersion = lib.trivial.release;
      expectedVersion = "27.05";
    in
    [
      {
        assertion = lib.versionAtLeast currentVersion expectedVersion;
        message = "Jovian NixOS requires NixOS unstable (version >= ${expectedVersion}) to work; this is NixOS ${currentVersion}.";
      }
    ];
}
