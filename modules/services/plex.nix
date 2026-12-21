{
  flake.modules.nixos.plex = {
    lib,
    config,
    ...
  }:
    with lib; let
      cfg = config.mySystem.services.plex;
    in {
      options.mySystem.services.plex = {
        group = mkOption {
          type = types.str;
          default = "users";
          example = "users";
          description = "Group under which Plex runs";
        };
        dataDir = mkOption {
          type = types.str;
          example = "/tank/plex-config";
        };
        user = mkOption {
          type = types.str;
          default = "phundrak";
        };
      };
      config = {
        services.plex = {
          enable = true;
          inherit (cfg) user group dataDir;
          openFirewall = true;
        };
        boot.kernel.sysctl = {
          "kernel.unprivileged_userns_clone" = 1;
        };
      };
    };
}
