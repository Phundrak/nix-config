{
  flake.modules.nixos.system-account-creug = {
    lib,
    config,
    pkgs,
    ...
  }:
    with lib; let
      cfg = config.mySystem.users.creug;
    in {
      options.mySystem.users.creug = {
        extraGroups = mkOption {
          type = types.listOf types.str;
          default = [];
          example = ["docker"];
        };
        sudo = mkEnableOption "Make the user a superuser";
        trusted = mkOption {
          description = "Mark the user as trusted by Nix";
          default = cfg.sudo;
          example = true;
        };
      };

      config = {
        users.users.creug = {
          isNormalUser = true;
          description = "Greg";
          extraGroups =
            ["networkmanager" "dialout" "input"]
            ++ lists.optional cfg.sudo "wheel"
            ++ cfg.extraGroups;
          shell = pkgs.zsh;
          openssh.authorizedKeys.keyFiles = lib.filesystem.listFilesRecursive ../home/creug/keys;
        };
        nix.settings = mkIf cfg.trusted {
          trusted-users = ["creug"];
        };
      };
    };
}
