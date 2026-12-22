{
  pkgs,
  username,
  lib,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # hardware acceleration
  hardware.graphics.enable32Bit = true;
  hardware.graphics.extraPackages = with pkgs; [
    vaapiIntel
    libvdpau-va-gl
    vaapiVdpau
    intel-ocl
  ];
  hardware.graphics.extraPackages32 = with pkgs.pkgsi686Linux; [
    libva
    vaapiIntel
    libvdpau-va-gl
    vaapiVdpau
  ];

  # shell
  users.defaultUserShell = pkgs.bash;

  # hostname
  networking.hostName = "ahd";

  # Enable networking
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.scanRandMacAddress = false; # causes issues with some wifi networks

  # secrets
  sops.age.keyFile = lib.mkForce "/home/${username}/.config/sops/age/keys.txt";
  sops.defaultSopsFile = lib.mkForce ../../secrets/ahd.yaml;

  # backup, one restic job per app (role: roles/backup/restic.nix)
  backup.restic = {
    repository = "/var/lib/backups/restic";
    apps = {
      paperless.paths = [ "/var/lib/paperless" ];
      vaultwarden.paths = [ "/var/lib/vaultwarden" ];
      hass.paths = [ "/var/lib/hass" ];
      mealie.paths = [ "/var/lib/mealie" ];
    };
  };

  # vaultwarden: signups open to create the first account, set back to "false" afterwards
  virtualisation.oci-containers.containers.vaultwarden.environment.SIGNUPS_ALLOWED = "true";
}
