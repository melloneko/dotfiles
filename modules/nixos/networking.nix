{ ... }:
{
  flake.modules.nixos.networking = { host, ... }: {
    networking.hostName = host.name;
    networking.wireless.enable = true;
    networking.networkmanager.enable = true;

    networking.firewall = {
      enable = true;
      allowedTCPPorts = [ 22 ];
    };
  };
}
