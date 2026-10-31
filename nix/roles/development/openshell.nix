{ pkgs, inputs, pkgs-unstable, ... }:

{
  environment.systemPackages = [
    inputs.nixpkgs-philippheuer.packages.${pkgs.system}.openshell
    inputs.nixpkgs-philippheuer.packages.${pkgs.system}.openshell-gateway
  ];
}
