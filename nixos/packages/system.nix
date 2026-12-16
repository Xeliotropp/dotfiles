{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    at
    vim
    wget
    git
    brightnessctl
    cmake
    cargo
    rustc
    gcc
    asusctl
    docker
    docker-compose
    fzf
    jdk
    gradle
    jdt-language-server
    nodejs
    python3
    openssh
    ripgrep
    tmux
    tree
    udiskie
    unzip
    zip
    playerctl
    pulseaudio
    libnotify
    yazi
  ];
}
