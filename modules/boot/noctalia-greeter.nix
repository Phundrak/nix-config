{inputs, ...}: {
  flake-file.inputs.noctalia-greeter = {
    url = "github:noctalia-dev/noctalia-greeter";
    inputs.nixpkgs.follows = "nixpkgs";
  };
  flake.modules.nixos.noctalia-greeter = {
    imports = [inputs.noctalia-greeter.nixosModules.default];

    services.displayManager = {
      gdm.enable = false;
      noctalia-greeter = {
        enable = true;
        passwordless-sync-users = ["phundrak"];
        settings = {
          cursor.size = 24;
          keyboard = {
            layout = "fr";
            variant = "bepo";
          };
        };
      };
    };
  };
}
