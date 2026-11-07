{ pkgs, inputs, pkgs-unstable, ... }:

{
  environment.systemPackages = [
    inputs.nixpkgs-philippheuer.packages.${pkgs.stdenv.hostPlatform.system}.openshell
    inputs.nixpkgs-philippheuer.packages.${pkgs.stdenv.hostPlatform.system}.openshell-gateway
  ];
}
