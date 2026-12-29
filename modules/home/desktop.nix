# Desktop applications, terminal, and Wayland session helpers.
{ ... }:
{
  flake.modules.homeManager.desktop = { pkgs, ... }: {
    home.packages = with pkgs; [
      wezterm
      xwayland-satellite
      quickshell
      nwg-look
      kdePackages.qtmultimedia
      firefox-bin
      nautilus
      kdePackages.ark
      vesktop
      obsidian
      keepassxc
    ];
  };
}
