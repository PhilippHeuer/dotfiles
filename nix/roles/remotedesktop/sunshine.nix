### sunshine (remote desktop / game streaming host for moonlight clients)
#
# pairing: open the web ui at https://localhost:47990, set the admin credentials and enter the pin shown by moonlight
# remote access to the web ui: ssh -L 47990:localhost:47990 <host>

{ ... }:

{
  services.sunshine = {
    enable = true;
    autoStart = true; # user service, started with graphical-session.target
    capSysAdmin = true; # required for kms capture, which works independent of the compositor
    openFirewall = true; # tcp 47984-47990, 48010 / udp 47998-48000
  };
}
