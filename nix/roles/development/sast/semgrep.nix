{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.semgrep
  ];
}
