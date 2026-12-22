{ config, pkgs, lib, ... }:

let
  # renovate: datasource=docker depName=docker.io/homeassistant/home-assistant
  version = "2026.12.3";
in
{
  # systemd container service
  virtualisation.oci-containers.containers = {
    home-assistant = {
      image = "docker.io/homeassistant/home-assistant:" + version;
      autoStart = true;
      ports = [
        "8123:8123/tcp"
      ];
      volumes = [ "/var/lib/hass:/config" ];
    };
  };

  # create data dirs before start (never deletes anything)
  systemd.services."${config.virtualisation.oci-containers.backend}-home-assistant".preStart = lib.mkBefore ''
    mkdir -p -m 0750 /var/lib/hass
  '';

  # firewall (8123 = home-assistant ui)
  networking.firewall.allowedTCPPorts = [ 8123 ];
}
