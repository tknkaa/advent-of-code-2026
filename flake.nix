{
  description = "Advent of Code 2026 (PHP)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        php = pkgs.php84;
      in {
        devShells.default = pkgs.mkShell {
          packages = [
            php
            php.packages.composer
            pkgs.phpactor
          ];
        };
      });
}
