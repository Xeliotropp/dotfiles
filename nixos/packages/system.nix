{ pkgs, ... }:

{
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
    jdk
    nodejs
    python3
    openssh
    tmux
    tree
    udiskie
    unzip
    zip
  ];
}
