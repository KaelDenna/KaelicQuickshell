#!/bin/bash

# path to your wordlist
WORDLIST="$HOME/.config/Wind/windblownleaf.txt"

# get a single random line
LINE=$(shuf -n 1 "$WORDLIST")

# type it into the focused window
echo "$LINE"
