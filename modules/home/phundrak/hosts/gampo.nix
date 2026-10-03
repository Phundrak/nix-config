{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager."phundrak-gampo" = {config, ...}: {
    imports = [m.phundrak m.fullDesktop];

    home = {
      fullDesktop = true;
      cli.nh.flake = "${config.home.homeDirectory}/.dotfiles";
      phundrak.sshKey.content = builtins.readFile ../keys/id_gampo.pub;
    };
  };
}
