{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.gopls
  ];
}
