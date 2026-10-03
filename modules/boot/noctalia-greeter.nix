{inputs, ...}: {
  flake-file.inputs.noctalia-greeter = {
    url = "github:noctalia-dev/noctalia-greeter";
    inputs.nixpkgs.follows = "nixpkgs";
  };
  flake.modules.nixos.noctalia-greeter = {
    imports = [inputs.noctalia-greeter.nixosModules.default];
    # Unlock the GNOME keyring with the login password entered in the greeter
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.greetd.enableGnomeKeyring = true;
    programs.seahorse.enable = true;

    services.displayManager.noctalia-greeter = {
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
}
