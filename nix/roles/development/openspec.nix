{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.openspec
  ];
}
