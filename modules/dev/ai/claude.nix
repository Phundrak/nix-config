{
  flake.modules.homeManager.claude = {
    config,
    pkgs,
    ...
  }: {
    home.packages = let
      claude-jj = pkgs.writeShellScriptBin "claude-jj" ''
        ${pkgs.claude-code}/bin/claude --append-system-prompt 'CRITICAL: This repository uses Jujutsu (jj), NOT git. Never use git commands. Use jj equivalents.' "$@"
      '';
    in [claude-jj];
    programs.claude-code = {
      enable = true;
      enableMcpIntegration = true;
      configDir = "${config.xdg.configHome}/claude";
    };
  };
}
