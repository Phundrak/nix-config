{
  flake.modules.homeManager.bash = {
    config,
    lib,
    ...
  }:
    with lib; {
      programs.bash = let
        eatIntegration = config.programs.emacs.enable;
      in {
        enable = true;
        bashrcExtra =
          concatLines
          [
            (strings.optionalString eatIntegration ''[ -n "$EAT_SHELL_INTEGRATION_DIR" ] && source "$EAT_SHELL_INTEGRATION_DIR/bash"'')
            (strings.optionalString config.home.dev.vcs.jj.shellCompletion "source <(jj util completion bash)")
          ];
        enableCompletion = true;
        shellOptions = [
          "histappend"
          "cmdhist"
          "lithist"
          "checkwinsize"
          "extglob"
          "globstar"
          "checkjobs"
          "autocd"
          "cdspell"
          "dirspell"
        ];
      };
    };
}
