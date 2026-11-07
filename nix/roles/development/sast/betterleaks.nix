{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.betterleaks
  ];
}
