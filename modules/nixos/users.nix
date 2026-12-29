{ ... }:
{
  flake.modules.nixos.users = { host, pkgs, ... }: {
    users.users.${host.username} = {
      isNormalUser = true;
      description = host.username;
      extraGroups = [ "networkmanager" "wheel" ];
    };
    users.defaultUserShell = pkgs.zsh;
    programs.zsh.enable = true;
    system.activationScripts.fixHomePerms = ''
      chmod 711 ${host.homeDirectory}
    '';
  };
}
