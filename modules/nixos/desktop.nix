{ ... }:
{
  flake.modules.nixos.desktop = { pkgs, ... }:
    let
      # config/cursors holds a plain Xcursor theme (Xcur files + size aliases).
      # Install it as share/icons/"Wii Pointer" so Xcursor clients can find it
      # by name regardless of which user/compositor is running.
      wiiPointerCursor = pkgs.stdenvNoCC.mkDerivation {
        pname = "wii-pointer-cursor";
        version = "unstable";

        # Path with a space needs an explicit, store-safe source name.
        src = builtins.path {
          path = ../../config/cursors + "/Wii Pointer";
          name = "wii-pointer-cursor-source";
        };

        dontBuild = true;

        installPhase = ''
          runHook preInstall

          themeDir="$out/share/icons/Wii Pointer"
          mkdir -p "$themeDir"
          cp -r "$src/cursors" "$themeDir/"
          cat > "$themeDir/index.theme" <<'EOF'
          [Icon Theme]
          Name=Wii Pointer
          Comment=Wii Pointer cursor theme
          EOF

          runHook postInstall
        '';

        meta = {
          description = "Wii Pointer Xcursor theme";
          platforms = pkgs.lib.platforms.all;
        };
      };
    in {
      programs.hyprland = {
        enable = true;
        withUWSM = true; # recommended for most users
        xwayland.enable = true;
      };
      programs.kdeconnect.enable = true;

      programs.qylock = {
        enable = true;
        theme = "pixel-dusk-city";
        sddm.enable = true;
        quickshell.enable = true; # swap for whichever theme you land on
      };

      # Make the cursor theme discoverable by Qt/Wayland clients (including
      # the quickshell lockscreen) and by the SDDM greeter wrapper.
      environment.systemPackages = [ wiiPointerCursor ];

      # services.displayManager.gdm.enable = true;
      # services.displayManager.gdm.wayland = true;
      services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;
        # extraPackages are linked into the greeter's Qt wrapper environment.
        extraPackages = [ wiiPointerCursor ];
        # SDDM exports XCURSOR_THEME / XCURSOR_SIZE to the greeter from here.
        settings = {
          Theme = {
            CursorTheme = "Wii Pointer";
            CursorSize = 24;
          };
        };
        # default compositor is "weston", you can optionally change it to kwin
        # wayland.compositor = "kwin";
      };

      services.udisks2.enable = true;
      services.gvfs.enable = true;

      xdg.portal = {
        enable = true;
        extraPortals = with pkgs; [
          xdg-desktop-portal-gtk
          xdg-desktop-portal-hyprland
        ];
      };
    };
}
