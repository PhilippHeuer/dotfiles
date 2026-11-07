{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.nixfmt
  ];
}
