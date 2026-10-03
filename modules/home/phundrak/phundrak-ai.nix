{config, ...}: let
  m = config.flake.modules.homeManager;
in {
  flake.modules.homeManager.phundrak-ai = {
    config,
    pkgs,
    ...
  }: {
    imports = [
      m.ai
      m.opencode
      m.claude
    ];
    home.dev.ai = {
      mcpServers = {
        nix.command = "${pkgs.mcp-nixos}/bin/mcp-nixos";
        devenv = {
          command = "${pkgs.devenv}/bin/devenv";
          args = ["mcp"];
        };
        context7.command = "${pkgs.context7-mcp}/bin/context7-mcp";
        markitdown.command = "${pkgs.markitdown-mcp}/bin/markitdown";
      };
      opencode = {
        cli = {
          mouse = true;
          theme = "nord";
          attention = {
            enabled = true;
            notifications = true;
          };
          keybinds = {
            leader = "ctrl+x";
            "command_list" = "<leader><leader>";
          };
        };
        settings = {
          autoupdate = false;
          provider = {
            ollama = {
              npm = "@ai-sdk/openai-compatible";
              name = "Ollama (marpa)";
              options.baseURL = "http://marpa:11434/v1";
            };
            models = {
              "qwen3.5:9b".name = "Qwen 3.5 Medium";
              "gemma4:e4b".name = "Gemma E4B";
              "qwen2.5-coder:1.5b-base".name = "Qwen 2.5 Coder Light";
            };
          };
          permission = {
            "*" = "ask";
            glob = "allow";
            grep = "allow";
            read = {
              "*" = "allow";
              "*.env" = "deny";
              "*.env.*" = "deny";
              "*.env.example" = "allow";
            };
            skill = "allow";
            question = "allow";
            task = "allow";
            todowrite = "allow";
          };
          formatter.nixfmt = {
            command = ["nix" "fmt" "$FILE"];
            extensions = [".nix"];
          };
        };
        web = {
          enable = true;
          cors = config.sops.secrets."opencode/cors".path;
          mdns.enable = true;
        };
      };
    };
  };
}
