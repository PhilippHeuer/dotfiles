{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.zls
  ];
}
