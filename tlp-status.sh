#!/bin/bash

# --- Path dan Status ---
FORCED_STATUS_FILE="/tmp/tlp_forced_mode"
CHARGER_PATH="/sys/class/power_supply/ADP1/online" 
DEFAULT_MODE="BAT"

# Cek Status Charger Fisik (Diasumsikan 1 = AC, 0 = BAT)
if [ -f "$CHARGER_PATH" ] && grep -q "1" "$CHARGER_PATH" 2> /dev/null; then
    CHARGER_STATUS="AC"
else
    CHARGER_STATUS="BAT"
fi

# Cek Status Paksa (Manual Toggle)
if [ -f "$FORCED_STATUS_FILE" ]; then
    FORCED_MODE=$(cat "$FORCED_STATUS_FILE")
    TOOLTIP_PREFIX="Forced"
else
    # Jika belum di-toggle, gunakan status charger fisik (Auto Sync)
    FORCED_MODE="$CHARGER_STATUS"
    TOOLTIP_PREFIX="Auto Sync"
fi

# --- Logika Tampilan ---
if [ "$FORCED_MODE" = "AC" ]; then
    ICON=""
    TOOLTIP="$TOOLTIP_PREFIX Performance Mode (AC)"
    CLASS="performance"
elif [ "$FORCED_MODE" = "BAT" ]; then
    ICON=""
    TOOLTIP="$TOOLTIP_PREFIX Power Saver Mode (BAT)"
    CLASS="power-saver"
else
    ICON="❓"
    TOOLTIP="Error: Unknown Mode"
    CLASS="error"
fi

# Kembalikan Output JSON ke Waybar
# Teks mencakup ikon dan mode (misal:  AC)
echo '{"text": "'"$ICON"' '"$FORCED_MODE"'", "tooltip": "'"$TOOLTIP"'", "class": "'"$CLASS"'"}'
