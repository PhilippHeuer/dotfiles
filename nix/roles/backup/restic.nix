{ config, pkgs, lib, ... }:

let
  cfg = config.backup.restic;
in
{
  # host config: base dir + one entry per app, each becomes its own restic job and repo (<repository>/<app>)
  options.backup.restic = {
    repository = lib.mkOption {
      type = lib.types.str;
      description = "Base directory, each app gets its own repository below it.";
    };
    apps = lib.mkOption {
      type = lib.types.attrsOf (lib.types.listOf lib.types.str);
      default = { };
      description = "App name -> paths to back up.";
    };
  };

  config = {
    # repository password, stored in the host's sops file
    sops.secrets."backup/restic/password" = lib.mkDefault { };

    environment.systemPackages = [ pkgs.restic ];

    services.restic.backups = lib.mapAttrs (name: paths: {
      initialize = true; # creates the repo on first run
      repository = "${cfg.repository}/${name}";
      passwordFile = config.sops.secrets."backup/restic/password".path;
      inherit paths;
      timerConfig = {
        OnCalendar = "03:00";
        Persistent = true; # catch up if the machine was off
      };
      pruneOpts = [
        "--keep-daily 7"
        "--keep-weekly 4"
        "--keep-monthly 6"
      ];
    }) cfg.apps;

    # create a local repository dir before start (never deletes anything)
    systemd.services = lib.mapAttrs' (
      name: _:
      lib.nameValuePair "restic-backups-${name}" {
        preStart = lib.mkIf (lib.hasPrefix "/" cfg.repository) (
          lib.mkBefore ''
            mkdir -p -m 0700 ${cfg.repository}/${name}
          ''
        );
      }
    ) cfg.apps;
  };
}
