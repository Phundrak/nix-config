{
  flake.modules.nixos.system-account-phundrak = {
    lib,
    config,
    pkgs,
    ...
  }:
    with lib; let
      cfg = config.mySystem.users.phundrak;
    in {
      options.mySystem.users.phundrak = {
        extraGroups = mkOption {
          type = types.listOf types.str;
          default = [];
          example = ["feedbackd"];
        };
      };

      config = {
        users.users.phundrak = {
          isNormalUser = true;
          description = "Lucien Cartier-Tilet";
          extraGroups =
            ["networkmanager" "wheel" "dialout" "plugdev" "games" "audio" "input"]
            ++ cfg.extraGroups;
          shell = pkgs.zsh;
          openssh.authorizedKeys.keyFiles = lib.filesystem.listFilesRecursive ../home/phundrak/keys;
        };
        nix.settings = {
          trusted-users = ["phundrak"];
        };
      };
    };
}
