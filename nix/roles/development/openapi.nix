{
  self,
  inputs,
  pkgs,
  ...
}:

{
  environment.systemPackages = [
    inputs.nixpkgs-philippheuer.packages.${pkgs.stdenv.hostPlatform.system}.openapi-changes
    inputs.nixpkgs-philippheuer.packages.${pkgs.stdenv.hostPlatform.system}.vacuum
    inputs.nixpkgs-philippheuer.packages.${pkgs.stdenv.hostPlatform.system}.oasdiff
    inputs.nixpkgs-philippheuer.packages.${pkgs.stdenv.hostPlatform.system}.printing-press
    pkgs.redocly
  ];
}
