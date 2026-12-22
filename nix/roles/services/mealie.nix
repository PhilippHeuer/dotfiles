{ config, pkgs, lib, ... }:

let
  # renovate: datasource=docker depName=ghcr.io/mealie-recipes/mealie
  version = "3.33.0";
in
{
  # systemd container
  virtualisation.oci-containers.containers = {
    mealie = {
      image = "ghcr.io/mealie-recipes/mealie:v" + version;
      autoStart = true;
      ports = [ "9000:9000/tcp" ];
      environment = {
        ALLOW_SIGNUP = lib.mkDefault "false";
        TZ = config.time.timeZone; # Europe/Berlin via nixos/locale.nix
        BASE_URL = lib.mkDefault "http://mealie.home";
      };
      volumes = [
        "/var/lib/mealie:/app/data"
      ];
    };
  };

  # create data dirs before start (never deletes anything)
  systemd.services."${config.virtualisation.oci-containers.backend}-mealie".preStart = lib.mkBefore ''
    mkdir -p -m 0750 /var/lib/mealie
  '';

  services.traefik.dynamicConfigOptions.http.routers.mealie = {
    rule = lib.mkDefault "Host(`mealie.home`)";
    service = "mealie";
    entrypoints = [ "web" "websecure" ];
  };
  services.traefik.dynamicConfigOptions.http.services.mealie = {
    loadBalancer = {
      servers = [
        {
          url = "http://localhost:9000";
        }
      ];
    };
  };

  # firewall for local access
  networking.firewall.allowedTCPPorts = [ 9000 ];
}
