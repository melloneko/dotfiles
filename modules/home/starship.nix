{ ... }:
{
  flake.modules.homeManager.starship = {
    programs.starship = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        format = "$directory$git_branch$git_status$vi_mode$character";
        vi_mode = {
          format = "[$mode]($style) ";
          style = "bold #82d3e0";
          symbols = {
            viins = "I";
            vicmd = "N";
          };
        };
        directory = {
          truncation_length = 4;
          style = "bold #bac6ea";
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
        hostname = {
          format = "[$hostname]($style) ";
          style = "#899294";
          ssh_only = false;
        };
      };
    };
  };
}
