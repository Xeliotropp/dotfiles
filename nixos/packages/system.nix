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
    gnome-keyring
    jdk
    openssh
    tmux
    tree
    udiskie
    unzip
    zip
  ];
}
