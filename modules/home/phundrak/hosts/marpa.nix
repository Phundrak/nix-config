{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager."phundrak-marpa" = {config, ...}: {
    imports = [
      m.phundrak
      m.ollama
      m.fullDesktop
      m.phundrak-zellij
    ];

    home = {
      fullDesktop = true;
      gpuType = "amd";
      cli.nh.flake = "${config.home.homeDirectory}/.dotfiles";
      dev.ai.ollama.gpu = "rocm";
      desktop.sway.output = {
        "DP-1" = {
          pos = "1080 550";
          res = "3440x1440";
        };
        "DP-2" = {
          pos = "0 0";
          res = "2560x1080";
          transform = "270";
        };
      };
      phundrak.sshKey.content = builtins.readFile ../keys/id_marpa.pub;
    };
  };
}
