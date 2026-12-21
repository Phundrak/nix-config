{
  flake.modules.nixos.jellyfin = {
    config,
    lib,
    ...
  }:
    with lib; let
      cfg = config.mySystem.services.jellyfin;
    in {
      options.mySystem.services.jellyfin = {
        dataDir = mkOption {
          type = types.str;
          default = "/tank/jellyfin/data";
          example = "/tank/jellyfin/data";
        };
        user = mkOption {
          type = types.str;
          default = "phundrak";
        };
        group = mkOption {
          type = types.str;
          default = "users";
        };
      };
      config.services.jellyfin = {
        enable = true;
        inherit (cfg) group user dataDir;
      };
    };
}
