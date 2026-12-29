{ ... }:
{
  flake.modules.nixos.networking = {
    networking.hostName = "nixos";
    networking.wireless.enable = true;
    networking.networkmanager.enable = true;

    networking.firewall.enable = false;
  };
}
