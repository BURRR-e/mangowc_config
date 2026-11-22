#!/bin/bash

# Opzioni
logout="󰗽  Logout"
reboot="  Reboot"
shutdown="  Shutdown"

# Metti tutto in una variabile
options="$logout\n$reboot\n$shutdown"

# Apri Rofi
selected_option=$(echo -e "$options" | rofi -dmenu -i -p "Power" -config ~/.config/rofi/config.rasi)

# Esegui il comando in base alla scelta
case "$selected_option" in
    "$logout")
       mmsg dispatch quit
        ;;
    "$reboot")
        systemctl reboot
        ;;
    "$shutdown")
        systemctl poweroff
        ;;
esac
