{
  flake.modules.homeManager.game-packages = {
    pkgs,
    lib,
    ...
  }:
    with lib; let
      vs-cairn = pkgs.callPackage ../../../packages/cairn.nix {};
    in {
      home.packages = with pkgs; [
        atlauncher
        heroic
        openmw
        openttd-jgrpp
        moonlight-qt
        vintagestory
        vs-cairn
      ];
    };
}
