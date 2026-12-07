#!/usr/bin/env bash
# Menus for the waybar buttons and keybinds, all shown in fuzzel.
#   menu.sh             start menu (Arch button, like KDE's Application Launcher)
#   menu.sh power       lock / log out / suspend / hibernate / reboot / shut down
#   menu.sh screenshot  region / screen / window / screen in 5 s / open folder
#   menu.sh clipboard   clipboard history (cliphist), picked entry is copied again
#   menu.sh emoji       emoji picker (rofimoji), types the emoji into the focused window
#   menu.sh nightlight [on|toggle|status]  warm screen in the evening (wlsunset)
# Linked through ~/.config/waybar -> UwU/waybar.

pick() {  # pick <placeholder> <lines> : choose one line from stdin
    fuzzel --dmenu --prompt "❯ " --placeholder "$1" --lines "$2" --width 22
}
confirm() {  # risky actions ask again; "No" is first so Enter/Esc do nothing
    [ "$(printf 'No\nYes, %s\n' "$1" | fuzzel --dmenu --prompt "$1? " --lines 2 --width 24)" = "Yes, $1" ]
}
label() { printf '%s' "${1#*  }"; }  # drop the icon in front of the entry

power() {
    case "$(label "$(printf '%s\n' "  Lock" "  Log out" "  Suspend" \
        "  Hibernate" "  Reboot" "  Shut down" | pick power 6)")" in
        Lock)        loginctl lock-session ;;
        "Log out")   confirm "log out"   && niri msg action quit --skip-confirmation ;;
        Suspend)     systemctl suspend ;;
        Hibernate)   confirm "hibernate" && systemctl hibernate ;;
        Reboot)      confirm "reboot"    && systemctl reboot ;;
        "Shut down") confirm "shut down" && systemctl poweroff ;;
    esac
}

screenshot() {
    # niri saves to ~/Pictures/Screenshots and copies to the clipboard
    case "$(label "$(printf '%s\n' "  Region" "  Screen" "  Window" \
        "  Screen in 5 s" "  Open folder" | pick screenshot 5)")" in
        Region)          niri msg action screenshot ;;
        Screen)          sleep 0.3; niri msg action screenshot-screen ;;
        Window)          niri msg action screenshot-window ;;
        "Screen in 5 s") sleep 5; niri msg action screenshot-screen ;;
        "Open folder")   dolphin ~/Pictures/Screenshots ;;
    esac
}

clipboard() {
    command -v cliphist >/dev/null || { notify-send "clipboard" "cliphist is not installed"; exit 1; }
    cliphist list | pick clipboard 12 | cliphist decode | wl-copy
}

emoji() {
    command -v rofimoji >/dev/null || { notify-send "emoji" "rofimoji is not installed"; exit 1; }
    rofimoji --selector fuzzel --typer wtype --clipboarder wl-copy
}

# Night light: warm from sunset to sunrise. Fixed times instead of a location, so no
# coordinates end up in the repo. 6500K = normal daylight, 4000K = warm at night.
NIGHT_ARGS=(-S 07:00 -s 20:00 -T 6500 -t 4000)

nightlight() {
    case "${1:-toggle}" in
        on)     pgrep -x wlsunset >/dev/null || exec wlsunset "${NIGHT_ARGS[@]}" ;;
        toggle) if pgrep -x wlsunset >/dev/null; then pkill -x wlsunset
                else setsid -f wlsunset "${NIGHT_ARGS[@]}" >/dev/null 2>&1; fi
                pkill -RTMIN+8 waybar ;;   # refresh the bar icon now
        status) if pgrep -x wlsunset >/dev/null; then
                    echo '{"alt":"on","class":"on","tooltip":"night light on (click: off)"}'
                else
                    echo '{"alt":"off","class":"off","tooltip":"night light off (click: on)"}'
                fi ;;
    esac
}

start() {
    case "$(label "$(printf '%s\n' "  Apps" "  Files" "  Settings" \
        "  Clipboard" "  Emoji" "  Screenshot" "  Power" | pick menu 7)")" in
        Apps)       fuzzel ;;
        Files)      dolphin ;;
        Settings)   systemsettings ;;
        Clipboard)  clipboard ;;
        Emoji)      emoji ;;
        Screenshot) screenshot ;;
        Power)      power ;;
    esac
}

case "${1:-start}" in
    start|power|screenshot|clipboard|emoji) "${1:-start}" ;;
    nightlight) nightlight "$2" ;;
    *) echo "usage: menu.sh [power|screenshot|clipboard|emoji|nightlight on|toggle|status]" >&2; exit 1 ;;
esac
