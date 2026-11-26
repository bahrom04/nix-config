{
  inputs,
  ...
}:
let
  pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
in
final: prev: {
  intel-lpmd = pkgs.callPackage ./package.nix { };
}
