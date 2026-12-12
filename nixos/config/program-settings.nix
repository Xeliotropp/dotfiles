{ ... }:

{
  nixpkgs.config.allowUnfree = true;

  programs.zsh.enable = true;
  programs.nix-ld.enable = true;
  programs.steam.enable = true;
  programs.hyprland.enable = true;

  qt = {
    enable = true;
    style = "kvantum";
  };

  

  virtualisation.docker.enable = true;

}
