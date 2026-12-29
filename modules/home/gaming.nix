# Game launchers and osu! tooling.
{ ... }:
{
  flake.modules.homeManager.gaming = { pkgs, ... }:
  let
    collection-manager = pkgs.writeShellApplication {
      name = "collection-manager";
      runtimeInputs = [ pkgs.wineWow64Packages.stable pkgs.winetricks ];
      text = ''
        export WINEPREFIX="$HOME/.local/share/collection-manager"
        export WINEARCH=win64
        if [ ! -d "$WINEPREFIX/drive_c/windows/Microsoft.NET" ]; then
          winetricks -q dotnet48
        fi
        exec wine "$HOME/Games/CollectionManager/CollectionManager.App.WinForms.exe" "$@"
      '';
    };
  in
  {
    home.packages = with pkgs; [
      prismlauncher
      osu-lazer-bin
      protonplus
      mangohud
      collection-manager
    ];
  };
}
