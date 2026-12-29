# Daily restic backups of /home/shrek.
#
# One-time setup before the timer activates:
#   sudo install -d -m 700 /etc/restic /mnt/backup
#   sudo restic -r /mnt/backup/restic init   # or point repository at a remote
#   echo 'your-password' | sudo tee /etc/restic/password >/dev/null
#   sudo chmod 600 /etc/restic/password
# The service is conditioned on those paths so it skips cleanly until ready.
{ ... }:
{
  flake.modules.nixos.backups = { host, ... }: {
    services.restic.backups."home" = {
      repository = "/mnt/backup/restic";
      passwordFile = "/etc/restic/password";
      paths = [ host.homeDirectory ];
      exclude = [
        "${host.homeDirectory}/.cache"
        "${host.homeDirectory}/Downloads"
        "${host.homeDirectory}/Games"
      ];
      initialize = true;
      pruneOpts = [
        "--keep-daily 7"
        "--keep-weekly 4"
        "--keep-monthly 6"
      ];
      timerConfig = {
        OnCalendar = "daily";
        Persistent = true;
      };
    };

    # Don't fail daily until the repository and password are set up.
    systemd.services."restic-backups-home".unitConfig.ConditionPathExists = [
      "/etc/restic/password"
      "/mnt/backup"
    ];
  };
}
