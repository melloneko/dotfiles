{ inputs, ... }:
{
  flake.modules.nixos.shadows = {
    imports = [
      inputs.mango.nixosModules.mango
      inputs.DarkShadowShell.nixosModules.default
      inputs.luciole.nixosModules.default
    ];

    programs.mango.enable = true;
    programs.luciole.enable = true;
    programs.shadows-shell = {
      user = "shrek";
      sddm = true; # DarkShadow's Material 3 login screen
      niri = false;
    };

    # Keep the Quickshell bar/launcher alive across rebuilds and crashes.
    # rice-desktop keep supervises `qs -n -p .../rice-desktop` and restarts it
    # on failure; previously Mango's exec_once only started it at login, so a
    # crash during activation left the desktop without a bar until restarted.
    systemd.user.services.darkshadow-shell = {
      description = "DarkShadow's Shell (Quickshell desktop)";
      after = [ "graphical-session.target" ];
      requires = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      wantedBy = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "%h/.local/bin/rice-desktop keep";
        ExecStartPre = "+%h/.local/bin/rice-running rice-desktop kill";
        Restart = "always";
        RestartSec = "2s";
      };
    };
  };
}
