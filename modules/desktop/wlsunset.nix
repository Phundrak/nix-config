{
  flake.modules.homeManager.wlsunset = {lib, ...}: {
    services.wlsunset = {
      enable = true;
      latitude = lib.mkDefault 48.5;
      longitude = lib.mkDefault 2.2;
    };
  };
}
