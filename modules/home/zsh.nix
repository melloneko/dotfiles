{ ... }:
{
  flake.modules.homeManager.zsh = { lib, pkgs, ... }: {
    home.packages = [ pkgs.oh-my-zsh ];

    programs.zoxide.enable = true;
    programs.fzf.enable = true;
    programs.direnv.enable = true;

    # gcr-ssh-agent keeps the SSH key cached; new shells need its socket to
    # find it without prompting for a passphrase.
    home.sessionVariables.SSH_AUTH_SOCK = "/run/user/1000/gcr/ssh";

    programs.zsh = {
      enable = true;

      autocd = true;
      defaultKeymap = "viins"; # bindkey -v (vi mode, insert as default)

      # Syntax highlighting + suggestions + completion enhancement
      syntaxHighlighting = {
        enable = true;
        highlighters = [ "brackets" "pattern" ];
        # Match DarkShadow's Ghostty palette (icy cyan #82d3e0, dark #0e1415).
        styles = {
          command = "fg=#82d3e0";
          builtin = "fg=#82d3e0";
          function = "fg=#bac6ea";
          path = "fg=#bac6ea,bold";
          arg = "fg=#b1cbd0";
          string = "fg=#b1cbd0";
          comment = "fg=#899294,italic";
          unknown-token = "fg=#ffb4ab";
          flag = "fg=#b1cbd0";
          keyword = "fg=#82d3e0,bold";
          operator = "fg=#dee3e5";
          redirection = "fg=#ffb4ab";
          "bracket" = "fg=#dee3e5";
        };
        patterns = {
          "rm -rf *" = "fg=#ffb4ab,bold,bg=#00363d";
        };
      };
      autosuggestion = {
        enable = true;
        highlight = "fg=#899294";
        strategy = [ "history" "completion" ];
      };
      enableCompletion = true;

      history = {
        size = 10000;
        save = 10000;
        path = "$HOME/.histfile";
        ignorePatterns = [ "^ls" "^cd" "^fastfetch" "^clear" "^exit" ];
      };
      historySubstringSearch.enable = true;

      shellAliases = {
        update = "nix flake update --flake ~/nixos-config";
        rebuild = "nh os switch";
        clean = "nh clean all";
        opti = "nix store optimise";
        ll = "eza -la --icons --git";
        la = "eza -a --icons";
        lt = "eza --tree --level=2 --icons";
        cat = "bat";
        y = "yazi";
        gs = "git status";
        gl = "git log --oneline --decorate --graph -15";
        gc = "git commit";
        gp = "git push";
        nd = "nix develop";
      };

      # setopt/unsetopt lines with no dedicated home-manager option.
      setOptions = [
        "beep"
        "nomatch"
        "notify"
      ];
      # Run after fzf's zsh integration (order 910) so its widgets exist.
      initContent = lib.mkOrder 920 ''
        unsetopt extendedglob

        # Vi-mode cursor: beam in insert, block in normal.
        zle-keymap-select() {
          if [[ $KEYMAP == vicmd ]]; then
            printf '\e[2 q'
          else
            printf '\e[6 q'
          fi
        }
        zle-line-init() { printf '\e[6 q'; }
        zle -N zle-keymap-select
        zle -N zle-line-init

        # fzf history on Ctrl+R, fuzzy directory jump on Alt+C.
        bindkey '^R' fzf-history-widget
        bindkey '^[c' fzf-cd-widget

        # Quick launchers.
        bindkey -s '^f' 'yazi^M'
        bindkey -s '^o' 'lvim^M'

        fastfetch
      '';
    };
  };
}
