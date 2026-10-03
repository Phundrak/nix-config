{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager.home-base = {
    config,
    lib,
    ...
  }:
    with lib; let
      cfg = config.home;
    in {
      imports = [
        m.basics
        m.cli
        m.dev
        m.security
        m.shell
        m.bash
        m.zsh
      ];

      options.home = {
        fullDesktop = mkEnableOption "Enable most modules";
        gpuType = mkOption {
          type = types.nullOr (types.enum ["nvidia" "amd" "intel"]);
          default = null;
          example = "amd";
        };
      };
      config.home.cli.fullDesktop = mkDefault cfg.fullDesktop;
    };
}
