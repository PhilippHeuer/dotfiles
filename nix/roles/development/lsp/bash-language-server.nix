{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.bash-language-server
  ];
}
