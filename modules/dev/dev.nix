{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager.dev = {
    imports = [
      m.emacs
      m.vcs
    ];
  };
}
