{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    asusctl
    at
    brightnessctl
    cargo
    cmake
    docker
    docker-compose
    fzf
    gcc
    git
    gradle
    jdk
    jdt-language-server
    nil
    neovim
    libnotify
    nodejs
    openssh
    pay-respects
    playerctl
    pulseaudio
    python3
    ripgrep
    rustc
    tmux
    tree
    udiskie
    unzip
    vim
    wget
    yazi
    zip
  ];
}
