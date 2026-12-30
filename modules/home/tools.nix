# General-purpose CLI and system utilities.
{ ... }:
{
  flake.modules.homeManager.tools = { pkgs, ... }: {
    home.packages = with pkgs; [
      btop
      fastfetch
      unzip
      wget
      yazi
      openvpn
      syncthing
      pdfmm
      eza
      bat
      jq
      yq
      tealdeer
      duf
    ];
    # fastfetch/config.jsonc is owned by DarkShadow's Shell (rice writes it on
    # theme changes), so Home Manager must not link or back it up.
  };
}
