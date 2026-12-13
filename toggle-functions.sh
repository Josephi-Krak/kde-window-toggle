# Add these to ~/.bashrc, then bind a key to "bash -ic dc" / "bash -ic ytm" in KDE Settings > Shortcuts.

ytm() {
    local script="$HOME/.local/bin/focus-ytm.js"
    local plugin="focus-ytm-temp"
    gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.loadScript "$script" "$plugin" > /dev/null
    gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.start > /dev/null
    gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.unloadScript "$plugin" > /dev/null
    if ! pgrep -f "YouTube-Music.AppImage" > /dev/null 2>&1; then
        "$HOME/Applications/YouTube-Music.AppImage" --no-sandbox > /dev/null 2>&1 &
        disown
    fi
}

dc() {
    local script="$HOME/.local/bin/focus-discord.js"
    local plugin="focus-discord-temp"
    gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.loadScript "$script" "$plugin" > /dev/null
    gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.start > /dev/null
    gdbus call --session --dest org.kde.KWin --object-path /Scripting --method org.kde.kwin.Scripting.unloadScript "$plugin" > /dev/null
    if ! pgrep -x discord > /dev/null; then
        /usr/bin/discord > /dev/null 2>&1 &
        disown
    fi
}
