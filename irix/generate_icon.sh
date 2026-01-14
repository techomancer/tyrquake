#!/bin/sh

# Generate the icon header
if command -v convert >/dev/null 2>&1; then
    echo "Generating build/include/tyrquake_icon_128.h..."
    convert ../icons/tyrquake-1024x1024.png -resize 128x128 -define h:format=rgba -depth 8 -size 128x128 tyrquake_icon_128.h
else
    echo "Error: 'convert' command not found. Please install ImageMagick."
    exit 1
fi
