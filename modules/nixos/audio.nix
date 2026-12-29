{ ... }:
{
  flake.modules.nixos.audio = { host, ... }: {
    services.pipewire.enable = true;
    systemd.services.mpd.environment = {
      XDG_RUNTIME_DIR = "/run/user/${toString host.uid}";
    };
    services.mpd = {
      enable = true;
      user = host.username;
      group = "users";
      settings = {
        port = 6600;
        auto_update = "yes";
        music_directory = "${host.homeDirectory}/Music";
        audio_output = [
          {
            type = "pipewire";
            name = "Output";
            format = "44100:16:2";
            mixer_type = "software";
          }
          {
            type = "fifo";
            name = "Visualizer";
            path = "/tmp/mpd.fifo";
            format = "44100:16:2";
          }
        ];
      };
    };
  };
}
