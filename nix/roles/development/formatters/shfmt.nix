{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.shfmt
  ];
}
