#!/bin/bash

MONITOR="eDP-1"
RES="2880x1800"
SCALE="2"

AC_NAME=$(ls /sys/class/power_supply | grep -E 'AC|ADP' | head -n 1)
POWER="/sys/class/power_supply/$AC_NAME/online"

FREQ_AC="120.000000"
FREQ_BAT="60.000999"

set_rate(){
    STATUS=$(cat "$POWER")

    if [ "$STATUS" = "1" ]; then
        TARGET="$FREQ_AC"
    else
        TARGET="$FREQ_BAT"
    fi

    wlr-randr --output "$MONITOR" --mode "$RES"@"$TARGET" --scale "$SCALE"
    echo "$(date): Set ${TARGET}Hz"
}
set_rate

acpi_listen | while read -r event; do
    [[ "$event" == *ac_adapter* ]] || continue

    sleep 0.5
    set_rate
done
