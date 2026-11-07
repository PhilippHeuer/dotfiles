{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.ktfmt
  ];
}
