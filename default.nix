{ pkgs, lib, ... }: pkgs.buildNpmPackage {
  pname = "tsdown";
  version = "1.0.0";
  src = ./.;
  npmDepsHash = "sha256-SbEdaw2ZkXFkHNtLjHUIPZzZ/FJ33IVNskeCYb87B7Q=";
  postInstall = ''
    mv $out/bin/nix-tsdown $out/bin/tsdown
  '';

}
