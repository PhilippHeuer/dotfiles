{
  self,
  inputs,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    inputs.nixpkgs-philippheuer.packages.${pkgs.stdenv.hostPlatform.system}.driveguard
  ];
}
