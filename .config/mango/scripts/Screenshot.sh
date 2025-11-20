#!/bin/bash

SAVE_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$SAVE_DIR"
TEMP_FILE="/tmp/screenshot_$(date +%s).png"
EDITOR="swappy -f"

if [ -z "$1" ]; then
    echo "ERROR: Specify mode"
    echo "Use: $0 [region | output]"
    exit 1
fi

MODE="$1"

cleanup() {
    if [ -f "$TEMP_FILE" ] && [ "$SAVED" != "true" ]; then
        rm "$TEMP_FILE"
    fi
}
trap cleanup EXIT

wayfreeze --hide-cursor & PID=$!
sleep 0.1

case "$MODE" in
    region)
        GEOM=$(slurp)
        
        if [ -z "$GEOM" ]; then
            kill "$PID" 2>/dev/null
            exit 0
        fi
        
        grim -g "$GEOM" "$TEMP_FILE"
        ;;

    output)
        grim "$TEMP_FILE"
        ;;

    *)
        kill "$PID" 2>/dev/null
        echo "ERROR: Unknown mode"
        exit 1
        ;;
esac

kill "$PID" 2>/dev/null

wl-copy < "$TEMP_FILE"

ACTION=$(notify-send "Screenshot Taken" "Copied to clipboard" \
    -i "$TEMP_FILE" \
    --action="save=  Save" \
    --action="edit=  Edit" \
    --wait)

case "$ACTION" in
    "save")
        FINAL_PATH="$SAVE_DIR/Screenshot_$(date +'%Y-%m-%d_%H-%M-%S').png"
        mv "$TEMP_FILE" "$FINAL_PATH"
        SAVED="true"
        notify-send "Saved" "File: $FINAL_PATH" -i "$FINAL_PATH"
        ;;
    
    "edit")
        $EDITOR "$TEMP_FILE"
        SAVED="true"
        ;;
        
    *)
        ;;
esac
