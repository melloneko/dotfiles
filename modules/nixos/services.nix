{ ... }:
{
  flake.modules.nixos.services = { host, pkgs, ... }: {
    services.upower.enable = true;
    services.power-profiles-daemon.enable = true;

    system.autoUpgrade.enable = true;
    system.autoUpgrade.allowReboot = true;
    system.autoUpgrade.flake = host.flakeDirectory;

    services.printing = {
      enable = true;
      drivers = [ pkgs.epson-escpr ];
    };

    services.avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    services.openssh = {
      enable = true;
      openFirewall = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        AllowUsers = [ host.username ];
        MaxAuthTries = 3;
        PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
      };
    };
  };
}
