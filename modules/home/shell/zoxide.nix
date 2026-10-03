{
  flake.modules.homeManager.zoxide = {
    lib,
    config,
    ...
  }:
    with lib; let
      cfg = config.home.shell.zoxide;
    in {
      options.home.shell.zoxide.replaceCd = mkEnableOption "Replace cd with zoxide";
      config.programs.zoxide = {
        enable = true;
        options = mkIf cfg.replaceCd [
          "--cmd cd"
        ];
      };
    };
}
