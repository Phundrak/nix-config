{inputs, ...}: {
  flake-file.inputs.spicetify = {
    url = "github:Gerg-L/spicetify-nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.modules.homeManager.spotify = {
    pkgs,
    lib,
    ...
  }: let
    inherit (pkgs.stdenv.hostPlatform) system;
    spicePkgs = inputs.spicetify.legacyPackages.${system};
  in {
    imports = [inputs.spicetify.homeManagerModules.default];
    programs = {
      spotify-player.enable = true;
      spicetify = {
        enable = lib.mkDefault true;
        theme = spicePkgs.themes.sleek;
        colorScheme = "Nord";
      };
    };
  };
}
