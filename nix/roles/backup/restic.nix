{ config, pkgs, lib, ... }:

let
  cfg = config.backup.restic;

  # stagger jobs without a custom schedule: first at 02:00, then every hour (alphabetical order)
  startMinute = 2 * 60;
  offsetMinutes = 60;
  pad = n: lib.fixedWidthNumber 2 n;
  staggered = lib.listToAttrs (
    lib.imap0 (
      i: name:
      let
        m = lib.mod (startMinute + i * offsetMinutes) (24 * 60);
      in
      lib.nameValuePair name "${pad (m / 60)}:${pad (lib.mod m 60)}"
    ) (lib.attrNames (lib.filterAttrs (_: app: app.schedule == null) cfg.apps))
  );
in
{
  # host config: base dir + one entry per app, each becomes its own restic job and repo (<repository>/<app>)
  options.backup.restic = {
    repository = lib.mkOption {
      type = lib.types.str;
      description = "Base directory, each app gets its own repository below it.";
    };
    apps = lib.mkOption {
      default = { };
      description = "App name -> backup job settings.";
      type = lib.types.attrsOf (
        lib.types.submodule {
          options = {
            paths = lib.mkOption {
              type = lib.types.listOf lib.types.str;
              description = "Paths to back up.";
            };
            exclude = lib.mkOption {
              type = lib.types.listOf lib.types.str;
              default = [ ];
              description = "Exclude patterns.";
            };
            schedule = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
              description = "systemd OnCalendar, null = daily staggered slot.";
            };
            pruneOpts = lib.mkOption {
              type = lib.types.listOf lib.types.str;
              default = [
                "--keep-daily 7"
                "--keep-weekly 4"
                "--keep-monthly 6"
              ];
              description = "Retention passed to restic forget.";
            };
          };
        }
      );
    };
  };

  config = {
    # repository password, stored in the host's sops file
    sops.secrets."backup/restic/password" = lib.mkDefault { };

    environment.systemPackages = [ pkgs.restic ];

    services.restic.backups = lib.mapAttrs (name: app: {
      initialize = true; # creates the repo on first run
      repository = "${cfg.repository}/${name}";
      passwordFile = config.sops.secrets."backup/restic/password".path;
      inherit (app) paths exclude pruneOpts;
      timerConfig = {
        OnCalendar = if app.schedule != null then app.schedule else staggered.${name};
        Persistent = true; # catch up if the machine was off
      };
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
