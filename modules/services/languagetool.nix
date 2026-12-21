{
  flake.modules.nixos.languagetool = {
    config,
    lib,
    ...
  }:
    with lib; let
      cfg = config.mySystem.services.languagetool;
    in {
      options.mySystem.services.languagetool = {
        port = mkOption {
          type = types.port;
          default = 8081;
          example = 80;
        };
      };
      config.services.languagetool = {
        enable = true;
        inherit (cfg) port;
      };
    };
}
