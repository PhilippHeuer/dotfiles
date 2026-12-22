{ config, pkgs, lib, ... }:

let
  # renovate: datasource=docker depName=docker.io/vaultwarden/server
  version = "1.38.0";
  sslDir = "/var/lib/vaultwarden/ssl";
in
{
  # systemd container
  virtualisation.oci-containers.containers = {
    vaultwarden = {
      image = "docker.io/vaultwarden/server:" + version;
      autoStart = true;
      ports = [ "8222:80/tcp" ];
      environment = {
        SIGNUPS_ALLOWED = lib.mkDefault "false";
        SENDS_ALLOWED = lib.mkDefault "false"; # disable bitwarden send
        TZ = config.time.timeZone;
        # serve https directly on the port, cert lives in the /data volume
        ROCKET_TLS = ''{certs="/data/ssl/cert.pem",key="/data/ssl/key.pem"}'';
      };
      volumes = [
        "/var/lib/vaultwarden:/data"
      ];
    };
  };

  # create data dirs and a self-signed cert before start (cert only if missing)
  systemd.services."${config.virtualisation.oci-containers.backend}-vaultwarden".preStart = lib.mkBefore ''
    mkdir -p -m 0700 /var/lib/vaultwarden ${sslDir}
    if [ ! -f ${sslDir}/cert.pem ] || [ ! -f ${sslDir}/key.pem ]; then
      ${pkgs.openssl}/bin/openssl req -x509 -newkey rsa:4096 -sha256 -days 3650 -nodes \
        -keyout ${sslDir}/key.pem -out ${sslDir}/cert.pem \
        -subj "/CN=${config.networking.hostName}" \
        -addext "subjectAltName=DNS:${config.networking.hostName},DNS:vaultwarden.home,DNS:localhost,IP:127.0.0.1"
      chmod 0600 ${sslDir}/key.pem
    fi
  '';

  services.traefik.dynamicConfigOptions.http.routers.vaultwarden = {
    rule = lib.mkDefault "Host(`vaultwarden.home`)";
    service = "vaultwarden";
    entrypoints = [ "websecure" ];
    tls = { };
  };
  services.traefik.dynamicConfigOptions.http.services.vaultwarden = {
    loadBalancer = {
      servers = [
        {
          url = "https://localhost:8222";
        }
      ];
      serversTransport = "vaultwarden";
    };
  };
  # backend uses the self-signed cert
  services.traefik.dynamicConfigOptions.http.serversTransports.vaultwarden.insecureSkipVerify = true;

  # firewall for local access
  networking.firewall.allowedTCPPorts = [ 8222 ];
}
