# NixOS-wide package settings: unfree allowance, Steam, fonts, and session env.
# User-facing packages live in the domain aspects under modules/home/.
{ ... }:
{
  flake.modules.nixos.packages = { pkgs, lib, ... }: {
    nixpkgs.config.allowUnfree = true;

    programs.steam.enable = true;

    environment.systemPackages = [ pkgs.home-manager ];

    fonts.packages = with pkgs; [
      nerd-fonts.fira-code
      monaspace
      nerd-fonts.jetbrains-mono
      monocraft
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
    ];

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
