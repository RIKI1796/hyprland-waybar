#!/bin/bash

# Pastikan signal ini sama dengan yang ada di waybar config ("signal": 10)
WAYBAR_SIGNAL=10 
STATUS_FILE="/tmp/tlp_forced_mode"

# Baca status saat ini
CURRENT_FORCED_MODE=$(cat "$STATUS_FILE" 2>/dev/null)

case "$CURRENT_FORCED_MODE" in
    "AC")
        # State 1: Dari AC pindah ke BAT (Power Saver)
        /usr/bin/sudo /usr/bin/tlp bat
        echo "BAT" > "$STATUS_FILE"
        /usr/bin/notify-send "TLP Profile Switched" "Forced Power Saver (BAT) Mode"
        ;;
    "BAT")
        # State 2: Dari BAT pindah ke AUTO (Reset Override)
        /usr/bin/sudo /usr/bin/tlp auto # Set TLP ke mode Auto
        rm -f "$STATUS_FILE"           # HAPUS FILE STATUS untuk mengaktifkan Auto Sync
        /usr/bin/notify-send "TLP Profile Switched" "Auto Sync Mode Restored"
        ;;
    *)
        # State 3: Default/Auto Sync. Pindah ke AC (Performance)
        /usr/bin/sudo /usr/bin/tlp ac
        echo "AC" > "$STATUS_FILE"
        /usr/bin/notify-send "TLP Profile Switched" "Forced Performance (AC) Mode"
        ;;
esac

# *** Wajib: Paksa Waybar me-refresh modul segera ***
pkill -SIGRTMIN+10 waybar
