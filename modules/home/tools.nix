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

    xdg.configFile."fastfetch/config.jsonc".source = ../../config/fastfetch/config.jsonc;
  };
}
