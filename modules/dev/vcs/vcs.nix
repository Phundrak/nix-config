{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager.vcs = {
    config,
    lib,
    pkgs,
    ...
  }:
    with lib;
    let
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
          default = "${pkgs.emacs}/bin/emacsclient -c -a ${pkgs.emacs}/bin/emacs";
        };
        publicKey = {
          content = mkOption {
            type = types.nullOr types.str;
            example = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGj+J6N6SO+4P8dOZqfR1oiay2yxhhHnagH52avUqw5h";
            default = null;
          };
          file = mkOption {
            type = with types; nullOr path;
            default = "/home/phundrak/.ssh/id_ed25519.pub";
          };
        };
      };

      config.home.dev.vcs = {
        git = {
          inherit (cfg) name email editor;
          publicKeyFile = cfg.publicKey.file;
        };
        jj = {
          inherit (cfg) name email editor;
          signing.sshKey = mkDefault (cfg.publicKey.file or cfg.publicKey.content);
          cz = {
            enable = mkDefault true;
            alias = mkDefault true;
          };
        };
      };
    };
}
