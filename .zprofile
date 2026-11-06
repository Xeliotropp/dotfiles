#export XDG_DATA_DIRS="$XDG_DATA_DIRS:/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share"
# if [[ -z $DISPLAY ]] && [[ $(tty) = /dev/tty1 ]]; then
#     start-hyprland
#     # startx;
# fi
if uwsm check may-start; then
  exec uwsm start hyprland-uwsm.desktop
fi
