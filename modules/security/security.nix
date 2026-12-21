{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager.security = {
    imports = [
      m.gpg
      m.ssh
    ];
  };
}
