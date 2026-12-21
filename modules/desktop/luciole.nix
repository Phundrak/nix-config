{inputs, ...}: {
  flake-file.inputs.luciole = {
    url = "github:noctalia-dev/luciole";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.nixos.luciole = {pkgs, ...}: let
    inherit (pkgs.stdenv.hostPlatform) system;
  in {
    imports = [inputs.luciole.nixosModules.default];
    programs.luciole.enable = true;
    services.gvfs.enable = true;
    xdg.portal = {
      extraPortals = [
        inputs.luciole.packages.${system}.default
        pkgs.xdg-desktop-portal-gtk
      ];
      config = let
        default = {
          default = ["gtk"];
          "org.freedesktop.impl.portal.FileChooser" = ["luciole" "gtk"];
        };
      in {
        common = default;
        sway = default;
        gnome = default;
      };
    };
    xdg.mime.defaultApplications = {
      "inode/directory" = [ "dev.noctalia.luciole.desktop" ];
      "application/x-gnome-saved-search" = [ "dev.noctalia.luciole.desktop" ];
    };
  };
}
