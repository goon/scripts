{
  description = "scripts";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs, ... }:
    {
      packages = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.runCommand "scripts" { } ''
            mkdir -p $out/bin
            cp ${./bin}/* $out/bin/
            chmod +x $out/bin/*
          '';
        }
      );

      overlays.default = final: prev: {
        goonScripts = self.packages.${final.stdenv.hostPlatform.system}.default;
      };
    };
}
