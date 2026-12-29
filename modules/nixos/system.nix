# NixOS-wide settings: unfree allowance, Steam, the home-manager CLI, and
# session variables. User-facing packages live in modules/home/ domain aspects.
{ ... }:
{
  flake.modules.nixos.system = { pkgs, lib, ... }: {
    nixpkgs.config.allowUnfree = true;

    programs.steam.enable = true;

    environment.systemPackages = [ pkgs.home-manager ];

    environment.sessionVariables = {
      NIXOS_OZONE_WL = "1";
      GST_PLUGIN_SYSTEM_PATH_1_0 = with pkgs.gst_all_1; lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
        gstreamer
        gst-plugins-base
        gst-plugins-good
        gst-plugins-bad
        gst-plugins-ugly
        gst-libav
      ];
    };
  };
}
