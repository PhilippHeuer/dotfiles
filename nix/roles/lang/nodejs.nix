{ pkgs, ... }:

{
  environment.systemPackages = [
    pkgs.nodejs_24
    #kgs.yarn
  ];
}
