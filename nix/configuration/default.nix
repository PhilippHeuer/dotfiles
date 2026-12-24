{
  inputs,
  outputs,
  self,
}:
let
  nixosRoles = import ../roles;

  # utility function to create a configuration
  mkConfiguration =
    {
      username,
      system ? "x86_64-linux",
      defaultModules ? true,
      extraModules ? [ ],
    }:
    inputs.nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {
        inherit
          inputs
          outputs
          self
          username
          system
          ;
        pkgs-unstable = import inputs.nixpkgs-unstable {
          system = system;
          config.allowUnfree = true;
        };
        pkgs-ph = import inputs.nixpkgs-philippheuer {
          system = system;
          config.allowUnfree = true;
        };
      };
      modules =
        inputs.nixpkgs.lib.optionals defaultModules [
          self.nixosModules.default
        ]
        ++ extraModules;
    };

in
{
  # desktop
  desktop = mkConfiguration {
    username = "phx";
    extraModules = [
      # nixos
      ../nixos/bootloader.nix
      ../nixos/kernel.nix
      ../nixos/security.nix
      ../nixos/tpm.nix
      ../nixos/pullsecret.nix
      ../nixos/user-defaults.nix
      ../nixos/user.nix
      ../nixos/audio.nix
      ../nixos/virtualization.nix
      ../nixos/qemu.nix
      ../nixos/ssh.nix
      ../nixos/cacerts.nix
      ../nixos/proxy.nix
      ../nixos/ntp.nix
      ../nixos/smartd.nix
      #../nixos/flatpak.nix
      ../nixos/de-sddm.nix
      ../nixos/de-plasma.nix
      # core
      nixosRoles.default
      nixosRoles.security-server
      nixosRoles.terminal
      nixosRoles.multimedia
      nixosRoles.wm-hyprland
      nixosRoles.desktop
      # user
      nixosRoles.secretmanagement # secret management
      nixosRoles.development # development tools
      nixosRoles.ide # ide
      nixosRoles.lang # language toolchains
      nixosRoles.container # container runtime
      nixosRoles.admin # admin tools
      nixosRoles.communication # communication
      nixosRoles.streaming # streaming
      nixosRoles.forensic # forensic
      nixosRoles.games # games
      # misc
      ../roles/misc/qbittorrent.nix # torrent
      ../roles/misc/gramps.nix # genealogy / family tree
      ../roles/misc/krita.nix # creative / painting
      # variant
      ./desktop
    ];
  };

  # laptop (for testing)
  laptop = mkConfiguration {
    username = "phx";
    extraModules = [
      # nixos
      ../nixos/bootloader.nix
      ../nixos/kernel.nix
      ../nixos/security.nix
      ../nixos/tpm.nix
      ../nixos/pullsecret.nix
      ../nixos/user-defaults.nix
      ../nixos/user.nix
      ../nixos/audio.nix
      ../nixos/virtualization.nix
      ../nixos/qemu.nix
      ../nixos/ssh.nix
      ../nixos/wifi.nix
      ../nixos/cacerts.nix
      ../nixos/proxy.nix
      ../nixos/ntp.nix
      ../nixos/smartd.nix
      #../nixos/flatpak.nix
      ../nixos/de-sddm.nix
      ../nixos/de-plasma.nix
      # core
      nixosRoles.default
      nixosRoles.security-server
      nixosRoles.terminal
      nixosRoles.multimedia
      nixosRoles.wm-hyprland
      nixosRoles.desktop
      #nixosRoles.driveencryption # drive encryption
      #nixosRoles.drivemonitoring # drive health monitoring
      # user
      nixosRoles.secretmanagement # secret management
      nixosRoles.development # development tools
      #nixosRoles.ide # ide
      nixosRoles.lang # language toolchains
      nixosRoles.container # container runtime
      nixosRoles.admin # admin tools
      nixosRoles.communication # communication
      #nixosRoles.streaming # streaming
      #nixosRoles.forensic # forensic
      # misc
      ../roles/browser/firefox.nix # web browser
      #../roles/multimedia/plex-player.nix
      #../roles/multimedia/jellyfin-player.nix
      # variant
      ./laptop
    ];
  };

  # runevm (developer virtual machine)
  runevm = mkConfiguration {
    username = "phx";
    extraModules = [
      # nixos
      ../nixos/bootloader.nix
      ../nixos/kernel.nix
      ../nixos/security.nix
      ../nixos/tpm.nix
      ../nixos/pullsecret.nix
      ../nixos/user-defaults.nix
      ../nixos/user.nix
      ../nixos/audio.nix
      ../nixos/ssh.nix
      ../nixos/cacerts.nix
      ../nixos/proxy.nix
      ../nixos/ntp.nix
      ../nixos/de-sddm.nix
      # core
      nixosRoles.default
      nixosRoles.security
      nixosRoles.terminal
      nixosRoles.wm-sway
      nixosRoles.desktop
      # user
      nixosRoles.secretmanagement # secret management
      nixosRoles.development # development tools
      nixosRoles.ai # ai coding agents
      nixosRoles.ide # ide
      nixosRoles.lang # language toolchains
      nixosRoles.container # container runtime
      nixosRoles.admin # admin tools
      # misc
      ../roles/remotedesktop/wayvnc.nix # remote desktop (vnc)
      #../roles/remotedesktop/sunshine.nix # remote desktop (moonlight)
      # variant
      ./runevm
    ];
  };

  # mhd
  mhd = mkConfiguration {
    username = "phx";
    extraModules = [
      # nixos
      ../nixos/bootloader.nix
      ../nixos/kernel.nix
      ../nixos/security.nix
      ../nixos/user-defaults.nix
      ../nixos/user.nix
      ../nixos/audio.nix
      ../nixos/ssh.nix
      #../nixos/wifi.nix
      ../nixos/cacerts.nix
      ../nixos/proxy.nix
      ../nixos/ntp.nix
      ../nixos/smartd.nix
      ../nixos/systemupdate.nix
      # core
      nixosRoles.default
      nixosRoles.security-server
      nixosRoles.terminal
      # user
      nixosRoles.container # container runtime
      ../roles/homeautomation/blocky.nix # blocky dns
      ../roles/ide/neovim.nix # editor
      # variant
      ./mhd
    ];
  };

  # ahd
  ahd = mkConfiguration {
    username = "phx";
    extraModules = [
      # nixos
      ../nixos/bootloader.nix
      ../nixos/kernel.nix
      ../nixos/security.nix
      ../nixos/user-defaults.nix
      ../nixos/user.nix
      ../nixos/audio.nix
      ../nixos/ssh.nix
      #../nixos/wifi.nix
      ../nixos/cacerts.nix
      ../nixos/proxy.nix
      ../nixos/ntp.nix
      ../nixos/smartd.nix
      ../nixos/systemupdate.nix
      # core
      nixosRoles.default
      nixosRoles.security-server
      nixosRoles.terminal
      # user
      nixosRoles.container # container runtime
      ../roles/ide/neovim.nix # editor
      # services
      ../roles/homeautomation/traefik.nix # traefik reverse proxy
      ../roles/homeautomation/blocky.nix # blocky dns
      ../roles/homeautomation/homeassistant.nix # home automation
      ../roles/mediaserver/paperless.nix # paperless document management
      ../roles/services/mealie.nix # recipe manager
      ../roles/services/vaultwarden.nix # password manager
      #../roles/vpn/tailscale.nix # tailscale vpn
      ../roles/backup/restic.nix # restic backups
      # variant
      ./ahd
    ];
  };

  # vault
  vault = mkConfiguration {
    username = "phx";
    extraModules = [
      # nixos
      ../nixos/bootloader.nix
      ../nixos/kernel.nix
      #../nixos/security.nix
      ../nixos/pullsecret.nix
      ../nixos/user-defaults.nix
      ../nixos/user.nix
      ../nixos/audio.nix
      ../nixos/ssh.nix
      #../nixos/wifi.nix
      ../nixos/cacerts.nix
      ../nixos/proxy.nix
      ../nixos/ntp.nix
      ../nixos/smartd.nix
      #../nixos/systemupdate.nix
      # core
      nixosRoles.default
      nixosRoles.security-server
      nixosRoles.terminal
      # user
      nixosRoles.container # container runtime
      nixosRoles.mediaserver # media server
      nixosRoles.homeautomation # home automation
      nixosRoles.driveencryption # drive encryption
      nixosRoles.drivemonitoring # drive health monitoring
      # misc
      ../roles/backup/restic.nix # restic backups
      ../roles/services/postgresql.nix # postgres database
      ../roles/services/neo4j.nix # neo4j
      #../roles/services/openwebui.nix # openwebui
      #../roles/services/litellm.nix # litellm
      # variant
      ./vault
    ];
  };
  vault-standby = mkConfiguration {
    username = "phx";
    extraModules = [
      # nixos
      ../nixos/bootloader.nix
      ../nixos/kernel.nix
      #../nixos/security.nix
      ../nixos/pullsecret.nix
      ../nixos/user-defaults.nix
      ../nixos/user.nix
      ../nixos/audio.nix
      ../nixos/ssh.nix
      #../nixos/wifi.nix
      ../nixos/cacerts.nix
      ../nixos/proxy.nix
      ../nixos/ntp.nix
      ../nixos/smartd.nix
      #../nixos/systemupdate.nix
      # core
      nixosRoles.default
      nixosRoles.security-server
      nixosRoles.terminal
      # user
      nixosRoles.container # container runtime
      nixosRoles.mediaserver # media server
      nixosRoles.homeautomation # home automation
      nixosRoles.driveencryption # drive encryption
      nixosRoles.drivemonitoring # drive health monitoring
      # misc
      ../roles/backup/restic.nix # restic backups
      ../roles/services/postgresql.nix # postgres database
      ../roles/services/openwebui.nix # openwebui
      # variant
      ./vault
    ];
  };

  # wsl
  wsl = mkConfiguration {
    username = "phx";
    extraModules = [
      # nixos
      ../nixos/pullsecret.nix
      ../nixos/user-defaults.nix
      ../nixos/user.nix
      ../nixos/audio-wsl.nix
      ../nixos/cacerts.nix
      ../nixos/proxy.nix
      ../nixos/ntp.nix
      # wsl
      inputs.nixos-wsl.nixosModules.wsl
      ../roles/clipboard-sync.nix
      # package managers
      ../nixos/flatpak.nix
      # core
      nixosRoles.default
      nixosRoles.security
      nixosRoles.terminal
      nixosRoles.multimedia
      nixosRoles.wm-sway
      nixosRoles.desktop
      # user
      nixosRoles.secretmanagement # secret management
      nixosRoles.development # development tools
      nixosRoles.ide # ide
      ../roles/ide/idea-ultimate.nix # idea
      nixosRoles.lang # language toolchains
      nixosRoles.container # container runtime
      nixosRoles.admin # admin tools
      nixosRoles.communication # communication
      nixosRoles.streaming # streaming
      nixosRoles.forensic # forensic
      nixosRoles.driveencryption # drive encryption
      nixosRoles.drivemonitoring # drive health monitoring
      # misc
      ../roles/misc/gramps.nix # genealogy / family tree
      # variant
      ./wsl
    ];
  };
}
