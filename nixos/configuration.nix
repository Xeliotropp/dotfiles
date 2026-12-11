{ config, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 0;
  boot.loader.systemd-boot.configurationLimit = 3;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Sofia";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  users.users."svetlyo" = {
    isNormalUser = true;
    description = " ";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      awww
      bat
      btop
      claude-code
      cliphist
      discord
      kdePackages.dolphin
      dunst
      fastfetch
      firefox
      fnm
      gimp
      gradle
      kitty
      krita
      kdePackages.qtstyleplugin-kvantum
      mpv
      neovim
      obs-studio
      ripgrep
      rofi
      steam
      stow
      pay-respects
      waybar
      wl-clipboard
      wlogout
      quickshell
      yazi
      zoxide
      zsh
    ];
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
     vim
     wget
     git
     brightnessctl
     cmake
     asusctl
     docker
     docker-compose
     fzf
     gnome-keyring
     jdk
     openssh
     tmux
     tree
     udiskie
     unzip
     zip
   ];

  programs.zsh.enable = true;
  programs.steam.enable = true;
  programs.hyprland.enable = true;

  virtualisation.docker.enable = true;

  services.asusd.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.udisks2.enable = true;
  services.openssh.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  nix.settings.experimental-features = ["nix-command" "flakes"];
  system.stateVersion = "26.11";

}
