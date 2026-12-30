{ ... }:
{
  flake.modules.homeManager.zsh = { pkgs, ... }: {
    home.packages = [ pkgs.oh-my-zsh ];

    programs.zoxide.enable = true;
    programs.fzf.enable = true;
    programs.direnv.enable = true;

    # Stale .zshrc from the previous Home Manager generation; let Home Manager
    # replace it with its generated zsh init.
    home.file = {
      "./.zshrc".force = true;
    };

    programs.zsh = {
      enable = true;

      autocd = true;
      defaultKeymap = "viins"; # bindkey -v (vi mode, insert as default)
      shellAliases = {
        update = "nix flake update --flake ~/nixos-config";
        rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config";
        clean = "nix-collect-garbage -d && sudo nixos-rebuild boot --flake ~/nixos-config#donkey";
        opti = "nix store optimise";
      };
      history = {
        size = 1000;
        save = 1000;
        path = "$HOME/.histfile";
      };

      # setopt/unsetopt lines with no dedicated home-manager option.
      initContent = ''
        setopt beep nomatch notify
        unsetopt extendedglob

        fastfetch
      '';
    };
  };
}
