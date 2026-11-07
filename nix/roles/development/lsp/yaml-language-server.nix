{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.yaml-language-server
  ];
}
