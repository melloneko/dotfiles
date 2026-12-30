# /modules/home/ollama.nix (or move to /modules/nixos/ollama.nix to match your comment convention)
{ ... }:
{
  flake.modules.nixos.ollama = { pkgs, ... }: {
    hardware.graphics.enable = true;

    services.ollama = {
      enable = true;
      package = pkgs.ollama;
      loadModels = [
        "qwen2.5-coder:7b"
        "qwen2.5-coder:3b"  # ~1.9 GB — fits cleanly in your 2.3 GiB free RAM
        "qwen3.5:4b"         # ~3.4 GB — use only when browser/heavy apps are closed
        "phi4-mini"          # ~2.5 GB — good alternative for step-by-step reasoning
      ];
      environmentVariables = {
        OLLAMA_VULKAN = "1";
        OLLAMA_FLASH_ATTENTION = "1";
        OLLAMA_KV_CACHE_TYPE = "q8_0";   # Cuts context RAM usage in half
        OLLAMA_KEEP_ALIVE = "3m";
        OLLAMA_MAX_LOADED_MODELS = "1";
        OLLAMA_NUM_PARALLEL = "1";
      };
    };

    zramSwap = {
      enable = true;
      memoryPercent = 50;
    };
  };

  flake.modules.homeManager.ollama = { pkgs, ... }: {
    home.packages = with pkgs; [
      alpaca # Lightweight GTK4 desktop GUI (~120 MB RAM)
    ];
  };
}
