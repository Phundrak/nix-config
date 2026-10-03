{
  flake.modules.homeManager.mbsync = {lib, ...}: {
    systemd.user.services.mbsync.unitConfig.After = ["sops-nix.service"];
    services.mbsync.enable = lib.mkDefault true;
    programs.mbsync.enable = true;
  };
}
