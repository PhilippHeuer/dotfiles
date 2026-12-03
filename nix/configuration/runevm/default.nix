{
  pkgs,
  username,
  lib,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ../shared/gpu-default.nix
  ];

  # bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 3;
  boot.loader.systemd-boot.editor = false; # disallow editing the kernel cmdline, the disk is unlocked automatically

  # unlock the root partition with the (virtual) tpm, falls back to the passphrase
  # enroll once: sudo systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/disk/by-uuid/3d82bb8e-6fd3-44f3-b0fe-454a92d35ebf
  boot.initrd.systemd.tpm2.enable = true;
  boot.initrd.luks.devices."luks-3d82bb8e-6fd3-44f3-b0fe-454a92d35ebf".crypttabExtraOpts = [ "tpm2-device=auto" ];

  # shell
  users.defaultUserShell = pkgs.bash;

  # hostname
  networking.hostName = "runevm";

  # Enable networking
  networking.networkmanager.enable = true;

  # video has no 3d acceleration, use software rendering for wlroots
  environment.sessionVariables = {
    WLR_RENDERER = "pixman";
    WLR_NO_HARDWARE_CURSORS = "1";
  };

  # extra libraries for unpatched (gui) binaries, merged with the base nix-ld libraries from nixos/base.nix
  programs.nix-ld.libraries = with pkgs; [
    xorg.libxcb
    libxkbcommon
    wayland
    vulkan-loader
    fontconfig
    freetype
  ];

  # auto login into sway, the session is accessed via vnc (wayvnc requires the user password)
  services.displayManager.defaultSession = "sway";
  services.displayManager.autoLogin = {
    enable = true;
    user = username;
  };
  services.displayManager.sddm.autoLogin.relogin = true; # start a new session if sway exits

  # Display configuration (included by the sway config)
  #
  # the session runs on a virtual headless output, which is used by wayvnc and resized to the vnc client window size.
  # the hyper-v display is only used for the login screen (sddm), after login it is disabled.
  environment.etc = {
    # use alt as the modifier key, super is captured by the host (vnc client)
    # included after ~/.config/sway/settings.d and before the keybinds in ~/.config/sway/config.d
    "sway/config.d/runevm-mod.conf" = {
      text = ''
        set $mod Mod1
      '';
    };
    "sway-display.conf" = {
      text = ''
        output Virtual-1 disable
        exec swaymsg create_output
      '';
    };
  };

  # secrets
  sops.age.keyFile = lib.mkForce "/home/${username}/.config/sops/age/keys.txt";
}
