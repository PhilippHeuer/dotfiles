{
  self,
  inputs,
  pkgs,
  ...
}:

{
  environment.systemPackages = [
    inputs.nixpkgs-philippheuer.packages.${pkgs.stdenv.hostPlatform.system}.primecodegen
  ];
}
