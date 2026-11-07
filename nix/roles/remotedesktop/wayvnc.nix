### wayvnc (vnc server for wlroots based compositors, e.g. sway / hyprland)
#
# listens on all interfaces, requires authentication (pam, system user credentials) over tls (vencrypt x509plain)
# connect a vnc viewer (e.g. TigerVNC) to <host>:5900, accept the self-signed certificate and log in with your system user name and password
#
# rsa-aes is offered by wayvnc as well, but neatvnc 1.0.4 fails the handshake with TigerVNC ("Client hash mismatch"),
# so disable RSA-AES in the client and use X509Plain / TLSPlain

{
  config,
  pkgs,
  username,
  ...
}:

let
  stateDir = "/home/${username}/.local/state/wayvnc";
  hostName = config.networking.hostName;

  # wayvnc injects input through its own virtual keyboard, which ignores the sway input config and defaults to "us".
  # reuse the system keymap (services.xserver.xkb, e.g. de + nodeadkeys) -> "--keyboard=de-nodeadkeys"
  xkb = config.services.xserver.xkb;
  keyboardLayout = if xkb.variant != "" then "${xkb.layout}-${xkb.variant}" else xkb.layout;

  # generate a self-signed tls certificate and the rsa key on first start
  generateKeys = pkgs.writeShellScript "wayvnc-generate-keys" ''
    if [ ! -f "${stateDir}/tls_key.pem" ] || [ ! -f "${stateDir}/tls_cert.pem" ]; then
      ${pkgs.openssl}/bin/openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:secp384r1 -sha384 \
        -days 3650 -nodes -keyout "${stateDir}/tls_key.pem" -out "${stateDir}/tls_cert.pem" \
        -subj "/CN=${hostName}" -addext "subjectAltName=DNS:${hostName}"
    fi
    if [ ! -f "${stateDir}/rsa_key.pem" ]; then
      ${pkgs.openssh}/bin/ssh-keygen -q -m pem -t rsa -b 4096 -N "" -f "${stateDir}/rsa_key.pem"
    fi
  '';

  configFile = pkgs.writeText "wayvnc-config" ''
    address=0.0.0.0
    port=5900
    enable_auth=true
    enable_pam=true
    private_key_file=${stateDir}/tls_key.pem
    certificate_file=${stateDir}/tls_cert.pem
    rsa_private_key_file=${stateDir}/rsa_key.pem
  '';
in
{
  environment.systemPackages = [
    pkgs.wayvnc
  ];

  # pam service used by wayvnc to verify the login
  security.pam.services.wayvnc = { };

  # user service, attaches to the running compositor session
  systemd.user.services.wayvnc = {
    description = "VNC server for wlroots based compositors";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      StateDirectory = "wayvnc"; # ~/.local/state/wayvnc
      ExecStartPre = "${generateKeys}";
      # --log-level=info: log authentication results
      # --max-fps=60: default is 30, intended for local network use
      # --keyboard: keymap of the virtual keyboard (layout[-variant])
      ExecStart = "${pkgs.wayvnc}/bin/wayvnc --log-level=info --max-fps=60 --keyboard=${keyboardLayout} --config ${configFile}";
      Restart = "on-failure";
      RestartSec = 5;
    };
  };

  # firewall for local access
  networking.firewall.allowedTCPPorts = [ 5900 ];
}
