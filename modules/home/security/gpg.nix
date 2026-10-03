{
  flake.modules.homeManager.gpg = {
    pkgs,
    lib,
    ...
  }:
    with lib; {
      programs.gpg = {
        enable = true;
        mutableKeys = true;
        mutableTrust = true;
      };
      services.gpg-agent = {
        enable = true;
        enableSshSupport = false;
        pinentry.package = mkDefault pkgs.pinentry-gnome3;
      };
    };
}
