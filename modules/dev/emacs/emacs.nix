{
  flake.modules.homeManager.emacs = {
    pkgs,
    lib,
    ...
  }:
    with lib; let
      package = with pkgs; ((emacsPackagesFor emacs).emacsWithPackages (
        epkgs:
          with epkgs; [
            mu4e
            pdf-tools
            tree-sitter
            tree-sitter-langs
            (treesit-grammars.with-grammars (grammar:
              with grammar; [
                tree-sitter-bash
                tree-sitter-comment
                tree-sitter-c
                tree-sitter-cpp
                tree-sitter-css
                tree-sitter-csv
                tree-sitter-dockerfile
                tree-sitter-dot
                tree-sitter-fish
                tree-sitter-go
                tree-sitter-http
                tree-sitter-java
                tree-sitter-javascript
                tree-sitter-jjtemplate
                tree-sitter-jsdoc
                tree-sitter-json
                tree-sitter-json5
                tree-sitter-just
                tree-sitter-markdown
                tree-sitter-markdown-inline
                tree-sitter-nix
                tree-sitter-rust
                tree-sitter-rust-format-args
                tree-sitter-scss
                tree-sitter-sql
                tree-sitter-toml
                tree-sitter-tsx
                tree-sitter-typescript
                tree-sitter-typst
                tree-sitter-vue
                tree-sitter-yaml
              ]))
          ]
      ));
    in {
      home.packages = with pkgs; [
        emacs-all-the-icons-fonts
        emacs-lsp-booster
      ];
      programs.emacs = {
        enable = true;
        inherit package;
      };
      services.emacs = {
        enable = true;
        inherit package;
        defaultEditor = true;
        startWithUserSession = "graphical";
        client = {
          enable = true;
          arguments = ["-c" "-a" "${package}/bin/emacs"];
        };
      };

      xdg.desktopEntries.mu4e = {
        name = "mu4e";
        genericName = "mu4e";
        comment = "Maildir Utils for Emacs";
        mimeType = ["x-scheme-handler/mailto"];
        noDisplay = true;
        exec = "${package}/bin/emacsclient -c -n -a ${package}/bin/emacs -e \"(browse-url-mail \\\"\\$*\\\")\"";
        terminal = false;
        categories = ["Network" "Email" "TextEditor" "Utility"];
      };

      xdg.desktopEntries.org-protocol = {
        name = "org-protocol";
        exec = "${package}/bin/emacsclient -c -n -a ${package}/bin/emacs %u";
        terminal = false;
        noDisplay = true;
        categories = ["System"];
        mimeType = ["x-scheme-handler/org-protocol"];
      };
    };
}
