{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  programs.fish.enable = true;
  programs.nix-ld.enable = true;
  programs.steam.enable = true;
  programs.hyprland.enable = true;
  programs.seahorse.enable = true;
  programs.devenv.enable = true;

  systemd.packages = [ pkgs.hyprpolkitagent ];

  services.xserver = {
    enable = true;
    desktopManager.lxqt.enable = true;
    displayManager.startx.enable = true;
  };
  qt.enable = true;

  virtualisation.docker.enable = true;

}
