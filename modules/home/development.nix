# Development tools and runtimes.
{ ... }:
{
  flake.modules.homeManager.development = { pkgs, ... }: {
    home.packages = with pkgs; [
      git
      lazygit
      neovim
      vim
      zed-editor
      vscode
      gcc
      gnumake
      gh
      python3
      nodejs
      ruby
      dotnet-sdk
      temurin-bin-25
      tree-sitter
      ripgrep
      fd
      opencode
      concord-tui
      tmux
    ];

    xdg.configFile = {
      "nvim/init.lua".source = ../../config/nvim/init.lua;
      "nvim/lua".source = ../../config/nvim/lua;
      "nvim/lazy-lock.json".source = ../../config/nvim/lazy-lock.json;
      "nvim/.stylua.toml".source = ../../config/nvim/.stylua.toml;
    };
  };
}
