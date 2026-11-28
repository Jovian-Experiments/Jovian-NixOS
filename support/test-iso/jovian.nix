{
  imports = [
    ../../modules
  ];

  jovian = {
    devices.steamdeck = {
      enable = true;
    };
    steam = {
      enable = true;
      autoStart = true;
      user = "deck";
      desktopSession = "gamescope-wayland";
    };
  };
  networking.networkmanager.enable = true;
}
