{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  programs.zsh.enable = true;
  programs.nix-ld.enable = true;
  programs.steam.enable = true;
  programs.hyprland.enable = true;
  programs.seahorse.enable = true;

  # polkit agent as a systemd user service (binary lives in libexec, not on PATH)
  systemd.packages = [ pkgs.hyprpolkitagent ];

  qt.enable = true;

  virtualisation.docker.enable = true;

}
