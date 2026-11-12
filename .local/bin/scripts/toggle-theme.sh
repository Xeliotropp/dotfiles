#!/usr/bin/env bash
# Toggle system dark/light theme (Rosé Pine <-> Rosé Pine Dawn)
cfg="$HOME/.config"
if [ "$(gsettings get org.gnome.desktop.interface color-scheme)" = "'prefer-dark'" ]; then
    scheme=prefer-light; gtk=Rosepine-B-MB-Light; waybar=rose-pine-dawn; rofi=rose-pine-dawn; dunst=rose-pine-dawn; wlogout=rose-pine-dawn
else
    scheme=prefer-dark; gtk=Rosepine-B-MB-Dark; waybar=rose-pine; rofi=rose-pine; dunst=rose-pine; wlogout=rose-pine
fi

# GTK / portal (ghostty, browsers, libadwaita apps follow this)
gsettings set org.gnome.desktop.interface color-scheme "$scheme"
gsettings set org.gnome.desktop.interface gtk-theme "$gtk"

# GTK3 apps (thunar) read settings.ini
dark=$([ "$scheme" = prefer-dark ] && echo 1 || echo 0)
for f in "$cfg/gtk-3.0/settings.ini" "$cfg/gtk-4.0/settings.ini"; do
    [ -f "$f" ] || continue
    sed -i --follow-symlinks -E "s|^gtk-theme-name=.*|gtk-theme-name=$gtk|; s|^gtk-application-prefer-dark-theme=.*|gtk-application-prefer-dark-theme=$dark|" "$f"
done
# thunar doesn't reload themes live; restart it
if pgrep -x thunar >/dev/null; then
    thunar -q 2>/dev/null; pkill -x thunar
    setsid -f thunar --daemon >/dev/null 2>&1
fi

# Waybar
sed -i --follow-symlinks -E "s|^[[:space:]]*@import \"[^\"]*\.css\";|@import \"$waybar.css\";|" "$cfg/waybar/style.css"
hyprctl reload; pkill waybar; setsid -f waybar >/dev/null 2>&1

# Rofi
sed -i "s|^@theme \".*/rofi/themes/rose-pine[^\"]*\.rasi\"|@theme \"$HOME/.config/rofi/themes/$rofi.rasi\"|" "$cfg/rofi/config.rasi"

# Wlogout (reads its style on each launch, no restart needed)
sed -i --follow-symlinks -E "s|^@import '[^']*\.css';|@import '$wlogout.css';|" "$cfg/wlogout/style.css"

# Dunst (dunstrc.d/*.conf overrides dunstrc)
cp "$cfg/dunst/themes/$dunst.conf" "$cfg/dunst/dunstrc.d/theme.conf"
pkill -x dunst; setsid -f dunst >/dev/null 2>&1; sleep 0.2

notify-send -t 1500 "Theme" "${scheme#prefer-}"
