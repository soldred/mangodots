#!/bin/bash

if [ -z "$1" ]; then
    echo "ERROR: Specify mode"
    echo "Use: $0 [region | output]"
    exit 1
fi

MODE=$1

case "$MODE" in
    region)
        hyprshot --freeze --clipboard-only -m region
        ;;
    output)
        hyprshot --clipboard-only -m output
        ;;
    *)
        echo "ERROR: Unknow mode '$MODE'."
        echo "Available modes: 'region' або 'output'"
        exit 1
        ;;
esac
