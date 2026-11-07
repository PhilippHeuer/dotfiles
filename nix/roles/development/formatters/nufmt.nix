{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.nufmt
  ];
}
