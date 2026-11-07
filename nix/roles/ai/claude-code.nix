{ pkgs-unstable, ... }:

{
  environment.systemPackages = [
    pkgs-unstable.claude-code
  ];
}
