{
  description = "tsdown";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = inputs: (
    inputs.flake-utils.lib.eachDefaultSystem (system: (
      let
        pkgs = inputs.nixpkgs.legacyPackages.${system};
        tsdown = (pkgs.callPackage ./default.nix { });
      in {
        packages = {
          tsdown = tsdown;
          default = tsdown;
        };
      }
    ))
  );
}
