{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.jdt-language-server
  ];
}
