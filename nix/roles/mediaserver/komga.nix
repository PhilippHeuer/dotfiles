{ config, pkgs, lib, ... }:

let
  # renovate: datasource=docker depName=ghcr.io/gotson/komga
  version = "1.30.3";
in
{
  # systemd container
  virtualisation.oci-containers.containers = {
    komga = {
      image = "ghcr.io/gotson/komga:" + version;
      autoStart = true;
      ports = [ "25600:25600/tcp" ];
      volumes = [
        "/var/lib/komga/config:/config"
        "/var/lib/komga/data:/data"
      ];
    };
  };

  # create data dirs before start (never deletes anything)
  systemd.services."${config.virtualisation.oci-containers.backend}-komga".preStart = lib.mkBefore ''
    mkdir -p -m 0750 /var/lib/komga/config /var/lib/komga/data
  '';

  services.traefik.dynamicConfigOptions.http.routers.komga = {
    rule = lib.mkDefault "Host(`komga.home`)";
    service = "komga";
    entrypoints = [ "web" "websecure" ];
  };
  services.traefik.dynamicConfigOptions.http.services.komga = {
    loadBalancer = {
      servers = [
        {
          url = "http://localhost:25600";
        }
      ];
    };
  };
}
