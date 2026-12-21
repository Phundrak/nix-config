{
  perSystem = {
    pkgs,
    lib,
    ...
  }: let
    website-export = pkgs.writeShellApplication {
      name = "website-export";
      runtimeInputs = [pkgs.emacs-nox];
      text = "emacs -Q --script export.el";
    };
    website-build = pkgs.writeShellApplication {
      name = "website-build";
      runtimeInputs = [pkgs.pnpm website-export];
      text = ''
        website-export
        pnpm install --frozen-lockfile
        pnpm build
      '';
    };
    website-deploy = pkgs.writeShellApplication {
      name = "website-deploy";
      runtimeInputs = [pkgs.wrangler website-build];
      text = ''
        if [[ -z "''${CLOUDFLARE_API_TOKEN:-}" ]]; then
          echo "Error: CLOUDFLARE_API_TOKEN is not set. Run this in CI only." >&2
          exit 1
        fi
        website-build
        wrangler pages deploy .vitepress/dist
      '';
    };
    mkApp = drv: {
      type = "app";
      program = lib.getExe drv;
    };
  in {
    packages = {inherit website-export website-build website-deploy;};
    apps = {
      website-export = mkApp website-export;
      website-build = mkApp website-build;
      website-deploy = mkApp website-deploy;
    };
  };
}
