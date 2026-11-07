{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.google-java-format
  ];
}
