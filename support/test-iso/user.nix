{ config, ... }:

{
  users.users = {
    "${config.jovian.steam.user}" = {
      isNormalUser = true;
      uid = 1000;
      extraGroups = [ "wheel" ];
      initialHashedPassword = "TEST_PASSWORD_DO_NOT_USE";
    };
    root = {
      initialHashedPassword = "TEST_PASSWORD_DO_NOT_USE";
    };
  };
  security.sudo.wheelNeedsPassword = false;
}
