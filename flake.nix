{
  description = "scripts";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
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
    };
}
