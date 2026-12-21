{
  flake.modules.nixos.ssh = {
    lib,
    config,
    ...
  }:
    with lib; let
      cfg = config.mySystem.services.ssh;
    in {
      options.mySystem.services.ssh = {
        allowedUsers = mkOption {
          type = types.listOf types.str;
          example = ["alice" "bob"];
          default = ["phundrak"];
        };
        passwordAuthentication = mkOption {
          type = types.bool;
          example = true;
          default = false;
        };
        port = mkOption {
          type = types.int;
          default = 22;
        };
      };
      config.services.openssh = {
        enable = true;
        ports = [cfg.port];
        settings = {
          AllowUsers = cfg.allowedUsers;
          PermitRootLogin = "no";
          PasswordAuthentication = cfg.passwordAuthentication;
        };
      };
    };
}
