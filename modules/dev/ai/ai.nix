{
  flake.modules.homeManager.ai = {
    config,
    lib,
    pkgs,
    ...
  }:
    with lib; let
      cfg = config.home.dev.ai;
      jsonFormat = pkgs.formats.json {};
    in {
      options.home.dev.ai.mcpServers = mkOption {
        inherit (jsonFormat) type;
        default = {};
      };
      config = {
        home.packages = [pkgs.graphify];
        programs.mcp = {
          enable = true;
          servers = cfg.mcpServers;
        };
      };
    };
}
