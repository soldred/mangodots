#!/bin/bash

MONITOR="eDP-1"
RES="2880x1800"
AC_FILE="/sys/class/power_supply/ACAD/online"

update_refresh_rate(){
    if [ -f "$AC_FILE" ]; then
        STATUS=$(cat "$AC_FILE")
    else
        STATUS=1
    fi

    if [ "$STATUS" == "1" ]; then
        wlr-randr --output "$MONITOR" --mode "${RES}@120Hz"
    else
        wlr-randr --output "$MONITOR" --mode "${RES}@60Hz"
    fi
}

update_refresh_rate

udevadm monitor --property --subsystem-match=power_supply | \
    grep --line-buffered "POWER_SUPPLY_ONLINE" | \
    while read -r line; do
    update_refresh_rate
done
