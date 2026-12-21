{
  flake.modules.homeManager.swaync = {pkgs, ...}: {
    config = {
      services.swaync.enable = true;
      home.packages = [pkgs.swaynotificationcenter];
    };
  };
}
