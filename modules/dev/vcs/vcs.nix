{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager.vcs = {
    config,
    lib,
    pkgs,
    ...
  }:
    with lib; let
      cfg = config.home.dev.vcs;
    in {
      imports = [m.git m.jujutsu];

      options.home.dev.vcs = {
        name = mkOption {
          type = types.str;
          default = "Lucien Cartier-Tilet";
        };
        email = mkOption {
          type = types.str;
          default = "lucien@phundrak.com";
        };
        editor = mkOption {
          type = types.str;
          default =
            if config.programs.emacs.enable
            then "${config.programs.emacs.package}/bin/emacsclient -c -a ${config.programs.emacs.package}/bin/emacs"
            else "${pkgs.nano}/bin/nano";
        };
        publicKey = {
          content = mkOption {
            type = types.nullOr types.str;
            example = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGj+J6N6SO+4P8dOZqfR1oiay2yxhhHnagH52avUqw5h";
            default = null;
          };
          file = mkOption {
            type = with types; nullOr path;
            default = "${config.home.homeDirectory}/.ssh/id_ed25519.pub";
          };
        };
      };

      config.home.dev.vcs = {
        jj.cz = {
          enable = mkDefault true;
          alias = mkDefault true;
        };
      };
    };
}
