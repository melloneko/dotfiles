# Audio, video, and music tooling.
{ ... }:
{
  flake.modules.homeManager.media = { pkgs, ... }: {
    home.packages = with pkgs; [
      mpv
      mpd
      mpc
      rmpc
      playerctl
      cava
      ani-cli
      pulseaudio
    ];

    xdg.configFile."rmpc".source = ../../config/rmpc;
  };
}
