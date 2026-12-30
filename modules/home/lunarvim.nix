# LunarVim (upstream is unmaintained and no longer packaged in nixpkgs).
# We install its runtime from the flake input and wrap the system Neovim with
# LUNARVIM_* environment variables so `lvim` behaves like the upstream launcher.
{ inputs, ... }:
{
  flake.modules.homeManager.lunarvim = { config, pkgs, ... }:
  let
    appName = "lvim";
    cacheHome = "${config.xdg.cacheHome}/lvim";
    dataHome = "${config.xdg.dataHome}/lvim";
    stateHome = "${config.xdg.stateHome}/lvim";
    runtimeDir = "${config.xdg.dataHome}/lunarvim";
    configDir = "${config.xdg.configHome}/lvim";
    cacheDir = "${config.xdg.cacheHome}/lunarvim";
    baseDir = "${inputs.lunarvim}";

    lvim = pkgs.writeShellApplication {
      name = appName;
      runtimeInputs = [ pkgs.neovim ];
      text = ''
        export NVIM_APPNAME="${appName}"
        export LUNARVIM_RUNTIME_DIR="${runtimeDir}"
        export LUNARVIM_CONFIG_DIR="${configDir}"
        export LUNARVIM_CACHE_DIR="${cacheDir}"
        export LUNARVIM_BASE_DIR="${baseDir}"
        export XDG_CACHE_HOME="${cacheHome}"
        export XDG_DATA_HOME="${dataHome}"
        export XDG_STATE_HOME="${stateHome}"
        exec -a "${appName}" nvim -u "$LUNARVIM_BASE_DIR/init.lua" "$@"
      '';
    };
  in
  {
    home.packages = [ lvim ];

    xdg.configFile."lvim/config.lua".source = ../../config/lvim/config.lua;
  };
}
