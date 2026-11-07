{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.gitleaks
  ];
}
