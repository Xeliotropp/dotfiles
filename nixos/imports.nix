{ config, pkgs, ... } : 

{
  imports = [ 
    ./hardware-configuration.nix
    ./packages/system.nix
    ./packages/user.nix
    ./config/program-settings.nix
    ./config/hardware-and-services.nix
    ./config/fonts.nix
    ./config/nix.nix
  ];
}
