{ ... }:
{
  flake.modules.nixos.bluetooth = {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        General = {
          ControllerMode = "dual";
          JustWorksRepairing = "always";
          Class = "0x000100";
          FastConnectable = true;
          Experimental = true;
        };
        Policy = {
          AutoEnable = true;
        };
      };
    };
    services.blueman.enable = true;
    hardware.xpadneo.enable = true; # Xbox controller
  };
}
