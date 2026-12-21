{inputs, ...}: {
  flake-file.inputs.droidloom.url = "github:denialwm/droidloom/nixos";

  flake.modules.nixos.droidloom = {
    imports = [inputs.droidloom.nixosModules.default];
    programs.droidloom = {
      enable = true;
      gapps = true;
    };
  };
}
