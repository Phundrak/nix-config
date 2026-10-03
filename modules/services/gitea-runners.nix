{
  flake.modules.nixos.gitea-actions-runner = {
    config,
    lib,
    ...
  }:
    with lib; let
      cfg = config.mySystem.dev.giteaActionsRunner;
    in {
      options.mySystem.dev.giteaActionsRunner = {
        numberOfInstances = mkOption {
          description = "How many of the same instance to run";
          type = types.int;
          default = 1;
          example = 4;
        };
        baseInstanceName = mkOption {
          description = ''
            Base name of the instance, which will be followed by the number of the instance.

            For instance, with a base name `marpa` and four instances, you'd get `marpa-1` through `marpa-4`.

            Uses by default the machine's hostname.
          '';
          type = types.str;
          example = "marpa";
          default = config.networking.hostName;
        };
        tokenFile = mkOption {
          description = "Path to a file containing a token to register the runner";
          type = types.path or types.string;
        };
        url = mkOption {
          description = "Base URL of the Gitea instance";
          type = types.str;
          example = "https://git.example.com";
        };
      };
      config.services.gitea-actions-runner.instances = let
        makeInstance = instanceId: let
          name = "${cfg.baseInstanceName}-${toString instanceId}";
        in
          lib.nameValuePair name {
            enable = true;
            inherit name;
            inherit (cfg) tokenFile url;
            labels = ["ubuntu-latest:docker://ghcr.io/catthehacker/ubuntu:runner-latest"];
          };
        instancesIds = lists.range 1 cfg.numberOfInstances;
      in
        lib.listToAttrs (map makeInstance instancesIds);
    };
}
