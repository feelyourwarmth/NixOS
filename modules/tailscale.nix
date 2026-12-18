{ ... }:

{
  services.tailscale.enable = true;

  services.openssh = {
    enable = true;
    openFirewall = false;

    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 22 ];

  users.users.feel.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFQlYrLuWDJy+HSoQqZXFO25XP2jBI3BNP24PwZlgbLZ u0_a370@localhost"
  ];
}
