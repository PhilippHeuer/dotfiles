# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  # Configure keymap in X11
  services.xserver = {
    enable = false;
    layout = "de";
    xkbVariant = "nodeadkeys";
    displayManager.gdm.enable = false;
    desktopManager.plasma6.enable = false;
  };

  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };

  # Configure console keymap
  console.keyMap = "de-latin1-nodeadkeys";

  # user account
  users.users.phx = {
    isNormalUser = true;
    description = "philipp";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages = with pkgs; [ ];

    # ssh keys
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIAbhI9hxpDxO8QQ4mrGeAvyypyarZ6SQwb6Is+Iz3uJ phx"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAICp00GP8aMaxCWgvthbDcqHMWcAwEwzgOcoatLqqaThdAAAAC3NzaDpwcmltYXJ5 phx-sk1"
      "sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIKOf6dQuq5reydB8gcuHIGWY3TP1MlSCyL0JELuvu9gwAAAAC3NzaDpwcmltYXJ5 phx-sk2"
      "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVA8b7evhtCxTBMCI4za1bV0e9JjeOp+16VQrN0S5rhs/yJenvEwh1FaIPbLZnZ6fwFcWGeabz0IR5vZMd1SX35QGut8Tir1cMwTbCZJrb4Dylwp5ZtLFg/GqkkBO41tzvMu00/8gvw+kt+F7g5gi3IdFYPtEbc1SEU6ycVe73nWVeXt0HcAB/NsGZcdbCB/ScJnIKo9P8O4JMsYHumDlf8guwhvTVF3thR1TgfrTIL1fT6sQISMXBFKv7q1H9ZLtAUIBp5aQQhkG3XTTVKXdNAsES4Sh/opcpxVfpMK7bbCCwshQTmPX7A0lhD+yP4cTHYHXfEcLhIhPE3qFlS2Nf4sBO8cdLDhbpvShf0UXAeOiGHphCCP6uoXaTyveaFSf8XTXEGC7V23eOTZT8FIabgCzG5/c0qdsOwnSdzTWp14g1nl0AKucKbRCdWXBXgkGPpfIEszd5AAPFiL28b2AleGGm760mshJv/Y+wvWFLeDSf88QRZbcd8oZ3oAibXB9madbGb+bYBz/gIkjk8IjYBwVG3qAfMg8SJQltl5Jzx0Qhn1PlnUVW6SmOaRVR3+RqCug+X+s0zSwzuhy/K6T4ODgb+Ne0ASh/hSFDr0kCTYP7cLfYguymTf4UWxIbAhbrGfFUJd+pd0R4UbPXsQWDzhQEYJt87xOVQX0V4n35j2eLTjlU6tKiW22ODT3fijWwR5wZivFB7SP+xMF0bIrtR55wHu+y+APwCLJc5NuHbO5BhL6LcVFC2Ju1TMMtXM6EQeLh8YFG4oAp6rgy2QOepGB6q0TyACAdif+6zbOt9cnIlNsBTOeurHVC+qTf8xiuDrwGQ0bpZ+WTYOV3wrmpm2QbU7KwYAwVnd8w11sIb7SU4DymspP4mJQ0UU83/cQbnwoXqacvDamuiBRKRqv+B7z4/aBNcNsuxfkJP7iq6dibW/dyPG+1MbfO20jnXAnepy+LQ8kqwgPo2/PQoOXyJGSyX1rnOQRtzDN+lvuJGmnZ44+sxgpyVLHjpGN2XctHRWT0qHCQD0p5wRDJH7pv19WkP8sQt45t93iS/yffZzzRGKJFZy+0LXXKr4DjH/KE1KG9tTANij+fLls4/VLPHhin63tVYNaQJ4HmM7WcSPADhR9F0CVV1mO41jhWu85byO7vqL8gtA5psbLnc/vGIR7kClSWK6wd42nIO2yesJeprSmMpAOudz5VlZC5uk6TXIyWVFMxR9KiuJSSaTKqB/grJhtL/eT7c6ispgV4Bdf5ZcLQr92v8I6RE9KGfV4aa4Xp+C6SYRwoWuxbBVGU6Q4n3MymcyyCbR+zqmFK176kYV3bO22d+LJpkGVHddAdt9tu9q0bkzrwKBVZSyk2V7aTxv10BS8cQ4bHwbYMENkYt6kJ2tCq6dSh0pVAzsdvMCnFaucJ4/h7JLY12LeogqN7l6LK5AYZjwXUzbYCBgNtPrJp3EEkedL/IXISlf3QZa/zgQnrlrz0XdkHKUgnrKB/oJ835AUzF2mtdJOJ9Cuqhe1xhz8TEtdubMdfYhe8fi0Jj2ZVy8UVxM0ocDByMIkWnPcYP43EAbAra4ExDfxm4+Cq1UD8AmBZ9D2iUAqFJ/b3i6hJ30Pc+0FUBaGRdJCH2U1S/bBl3Lye6W2okWMrRV4knz/njhGjNg2ucpmgHog9aXA2Ckmb4TINUjNEvhZGIzJyak150ieWBUP/cStLgkDFh0Sg5JvJn9o2dCiN36iIaWwpmv+lGYOVJLr4VBW89EZK77IhGzb8rmgY7x463A386wDNqfmsPDxp+E0VC phx-2027"
    ];
  };

  # allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # system packages
  environment.systemPackages = with pkgs; [
    neovim
    curl
  ];

  # sshd server
  services.openssh = {
    enable = true;

    settings = {
      # require public key authentication for better security
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;

      # disable root login
      PermitRootLogin = "no";

      # limit the number of authentication attempts
      MaxAuthTries = 10;
    };
  };

  system.stateVersion = "25.05";
}
