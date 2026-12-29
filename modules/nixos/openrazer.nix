# OpenRazer for the Razer Ornata Chroma: static white lighting with minimal
# dependencies (no GUI front-end).
{ ... }:
{
  flake.modules.nixos.openrazer = { host, pkgs, ... }: {
    hardware.openrazer = {
      enable = true;
      # Re-login once after enabling so the user is in the "openrazer" group.
      users = [ host.username ];
    };

    environment.systemPackages = [ pkgs.razer-cli ];

    systemd.user.services.razer-white = {
      description = "Set Razer keyboard lighting to static white";
      after = [ "openrazer-daemon.service" "graphical-session.target" ];
      requires = [ "openrazer-daemon.service" ];
      partOf = [ "graphical-session.target" ];
      wantedBy = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "oneshot";
        ExecStart = "${pkgs.razer-cli}/bin/razer-cli -e static -c ffffff";
      };
    };
  };
}
