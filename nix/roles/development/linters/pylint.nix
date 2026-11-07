{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.pylint
  ];
}
