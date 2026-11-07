{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.ansible-lint
  ];
}
