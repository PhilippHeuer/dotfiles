{
  config,
  pkgs,
  username,
  lib,
  ...
}:

{
  imports = [
    ./hardware-configuration-new.nix
  ];

  # hardware acceleration
  hardware.graphics.enable32Bit = true;
  hardware.graphics.extraPackages = with pkgs; [
    vaapiIntel
    libvdpau-va-gl
    vaapiVdpau
    intel-ocl
    intel-compute-runtime # OpenCL filter support (hardware tonemapping and subtitle burn-in)
    intel-media-driver
    intel-vaapi-driver
    vpl-gpu-rt # QSV on 11th gen or newer
  ];
  hardware.graphics.extraPackages32 = with pkgs.pkgsi686Linux; [
    libva
    vaapiIntel
    libvdpau-va-gl
    vaapiVdpau
  ];

  nixpkgs.config.packageOverrides = pkgs: {
    vaapiIntel = pkgs.vaapiIntel.override { enableHybridCodec = true; };
  };

  # shell
  users.defaultUserShell = pkgs.bash;

  # hostname
  networking.hostName = "vault";

  # Enable networking
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.scanRandMacAddress = false; # causes issues with some wifi networks

  # secrets
  sops.age.keyFile = lib.mkForce "/home/${username}/.config/sops/age/keys.txt";

  # media directories
  services.paperless.mediaDir = "/mnt/ironwolf_zl22hc50/application-data/paperless-media";
  services.immich.mediaLocation = "/mnt/ironwolf_zl22hc50/application-data/immich-media";
  virtualisation.oci-containers.containers.komga.volumes = [ "/mnt/ironwolf_zl22hc50/Literature:/mnt/ironwolf_zl22hc50/Literature" ];

  # backup, one restic job and repo per app (role: roles/backup/restic.nix)
  backup.restic = {
    repository = "/mnt/ironwolf_zl22hc50/Backups/Restic";
    apps = {
      hass.paths = [ "/var/lib/hass" ];
      komga.paths = [ "/var/lib/komga" ];
      jellyfin.paths = [ config.services.jellyfin.dataDir ];
      paperless.paths = [
        config.services.paperless.dataDir
        config.services.paperless.mediaDir
      ];
      # huge, many small files: weekly only, monthly snapshots come from retention
      plex = {
        paths = [ config.services.plex.dataDir ];
        exclude = [
          "*/Plex Media Server/Cache"
          "*/Plex Media Server/Codecs"
          "*/Plex Media Server/Crash Reports"
          "*/Plex Media Server/Logs"
        ];
        schedule = "Sun 06:00";
        pruneOpts = [
          "--keep-weekly 4"
          "--keep-monthly 3"
        ];
      };
    };
  };

  systemd.services = lib.mkMerge [
    # media disk is mounted at runtime: skip start while unmounted, start once the mount appears
    (lib.genAttrs [ "paperless-scheduler" "paperless-task-queue" "paperless-consumer" "paperless-web" "immich-server" "${config.virtualisation.oci-containers.backend}-komga" ] (_: {
      unitConfig.ConditionPathIsMountPoint = "/mnt/ironwolf_zl22hc50";
      wantedBy = [ "mnt-ironwolf_zl22hc50.mount" ];
      after = [ "mnt-ironwolf_zl22hc50.mount" ];
    }))
    # backups go to the media disk: skip while unmounted (timer-driven, not started on mount)
    (lib.mapAttrs' (name: _: lib.nameValuePair "restic-backups-${name}" {
      unitConfig.ConditionPathIsMountPoint = "/mnt/ironwolf_zl22hc50";
    }) config.backup.restic.apps)
  ];

  # endpoints
  services.traefik.dynamicConfigOptions.http.routers.traefikdashboard.rule = lib.mkForce "Host(`traefik.philippheuer.de`)";
  services.traefik.dynamicConfigOptions.http.routers.paperless.rule = lib.mkForce "Host(`paperless.philippheuer.de`)";
  services.traefik.dynamicConfigOptions.http.routers.jellyfin.rule = lib.mkForce "Host(`jellyfin.philippheuer.de`)";
  services.traefik.dynamicConfigOptions.http.routers.plex.rule = lib.mkForce "Host(`plex.philippheuer.de`)";
  services.traefik.dynamicConfigOptions.http.routers.immich.rule = lib.mkForce "Host(`immich.philippheuer.de`)";
  services.traefik.dynamicConfigOptions.http.routers.audiobookshelf.rule = lib.mkForce "Host(`audiobookshelf.philippheuer.de`)";
  services.traefik.dynamicConfigOptions.http.routers.komga.rule = lib.mkForce "Host(`komga.philippheuer.de`)";
  services.traefik.dynamicConfigOptions.http.routers.endurain.rule = lib.mkForce "Host(`endurain.philippheuer.de`)";
}
