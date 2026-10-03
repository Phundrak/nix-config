{
  flake.modules.homeManager.ssh = {
    config,
    lib,
    ...
  }:
    with lib; let
      cfg = config.home.security.ssh;
    in {
      options.home.security.ssh = {
        hosts = mkOption {
          type = types.nullOr types.path;
          default = null;
        };
      };

      config.programs.ssh = {
        enable = true;
        enableDefaultConfig = false;
        includes = lists.optional (cfg.hosts != null) cfg.hosts;
      };
    };
}
