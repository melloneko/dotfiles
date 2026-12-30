{ ... }:
{
  flake.modules.homeManager.starship = {
    programs.starship = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        # Clock + breadcrumbs + language/runtime versions + git + vi mode.
        # $time is the local clock; language/runtime modules are pulled in via
        # $all (starship deduplicates modules already named in `format`).
        format = "[ ](bold #82d3e0)$time$directory$all$vi_mode$character";
        add_newline = false;

        time = {
          disabled = false;
          style = "#899294";
          time_format = "%H:%M";
          format = "[🕙 $time]($style) ";
        };

        # Breadcrumb-style path: replace separators with a styled divider.
        directory = {
          truncation_length = 4;
          style = "bold #bac6ea";
          format = "[$path]($style) ";
          substitutions = [
            { from = "/"; to = "  "; }
          ];
        };

        vi_mode = {
          format = "[$mode]($style) ";
          style = "bold #82d3e0";
          symbols = {
            viins = "I";
            vicmd = "N";
          };
        };
        git_branch = {
          style = "bold #82d3e0";
        };
        character = {
          success_symbol = "[❯](bold #82d3e0)";
          error_symbol = "[❯](bold #ffb4ab)";
          vimcmd_symbol = "[❮](bold #82d3e0)";
        };
        cmd_duration = {
          min_time = 2000;
          format = " took [$duration]($style)";
        };
        nix_shell = {
          symbol = " ";
          style = "bold #82d3e0";
        };
        hostname = {
          format = "[$hostname]($style) ";
          style = "#899294";
          ssh_only = false;
        };
      };
    };
  };
}
