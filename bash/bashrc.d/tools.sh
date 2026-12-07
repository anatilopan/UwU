# --- fzf: Ctrl-R fuzzy history, Ctrl-T fuzzy file picker, Alt-C fuzzy cd ---
if command -v fzf &>/dev/null && [[ $- == *i* ]]; then
    eval "$(fzf --bash)"
fi

# --- fd: faster file listing for fzf (Ctrl-T / Alt-C), respects .gitignore ---
if command -v fd &>/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
fi

# --- eza: ls with icons and git status; plain ls fallback ---
if command -v eza &>/dev/null; then
    alias ls='eza --group-directories-first'
    alias ll='eza -lah --group-directories-first --git --icons'
    alias lt='eza --tree --level=2 --icons'
else
    alias ll='ls -lah'
fi

# --- Clipboard: `cmd | c` copies, `v` pastes; wl-clipboard on Wayland, xclip on X11 ---
if [[ -n $WAYLAND_DISPLAY ]] && command -v wl-copy &>/dev/null; then
    alias c='wl-copy'
    alias v='wl-paste'
elif command -v xclip &>/dev/null; then
    alias c='xclip -sel clip'
    alias v='xclip -o -sel clip'
fi

# --- bat: cat with syntax highlighting; `ansi` follows the terminal (Sakura Noir) colors ---
if command -v bat &>/dev/null; then
    export BAT_THEME=ansi
    alias man='MANPAGER="sh -c '\''col -bx | bat -l man -p'\''" man'   # colored man pages
fi

# --- yazi: `y` opens the file manager and cds to where you quit it ---
if command -v yazi &>/dev/null; then
    y() {
        local tmp cwd
        tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
        yazi "$@" --cwd-file="$tmp"
        IFS= read -r -d '' cwd < "$tmp"
        [ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
        rm -f -- "$tmp"
    }
fi
