# Assembly point — same role as modules/hosts/nixos.nix, but for the
# home-manager side. Everything referenced here is a self-contained aspect
# defined elsewhere under modules/home/.
{ config, ... }:
{
  flake.modules.homeManager.shrek = { host, ... }: {
    imports = [
      config.flake.modules.homeManager.development
      config.flake.modules.homeManager.lunarvim
      config.flake.modules.homeManager.desktop
      config.flake.modules.homeManager.media
      config.flake.modules.homeManager.gaming
      config.flake.modules.homeManager.tools
      config.flake.modules.homeManager.nh
      config.flake.modules.homeManager.omarchy-theme
      config.flake.modules.homeManager.umbriel
      config.flake.modules.homeManager.zed
      config.flake.modules.homeManager.starship
      config.flake.modules.homeManager.zsh
    ];

    # Home Manager needs a bit of information about you and the paths it
    # should manage.
    home.username = host.username;
    home.homeDirectory = host.homeDirectory;

    # This value determines the Home Manager release that your
    # configuration is compatible with. Don't change it just to match a
    # newer Home Manager — check the release notes first.
    home.stateVersion = "26.05";

    # Let Home Manager install and manage itself.
    programs.home-manager.enable = true;
  };
}
