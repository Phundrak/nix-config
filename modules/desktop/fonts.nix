{
  flake.modules.nixos.fonts = {
    pkgs,
    lib,
    ...
  }: {
    fonts = {
      enableDefaultPackages = true;
      packages =
        [
          pkgs.noto-fonts
          pkgs.noto-fonts-cjk-sans
          pkgs.noto-fonts-color-emoji
          pkgs.noto-fonts-lgc-plus
          pkgs.cascadia-code
        ]
        ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);
    };
  };
}
