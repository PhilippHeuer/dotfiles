{ pkgs, ... }:

{
  # join the tailnet once with: sudo tailscale up
  services.tailscale = {
    enable = true;
    openFirewall = true; # udp port for direct connections
  };

  # ssh over tailscale (lan ssh stays available via services.openssh.openFirewall)
  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 22 ];
}
