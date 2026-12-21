{
  flake.modules.nixos.endlessh = {
    config,
    lib,
    ...
  }:
    with lib; let
      cfg = config.mySystem.services.endlessh;
    in {
      options.mySystem.services.endlessh = {
        port = mkOption {
          type = types.port;
          default = 2222;
          example = 22;
        };
      };
      config.services.endlessh-go = {
        enable = true;
        inherit (cfg) port;
        openFirewall = true;
      };
    };
}
