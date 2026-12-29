#!/bin/zsh

echo "--- pacman update & upgrade ---"
( set -x; sudo pacman -Syu )

echo "--- mise tools upgrade ---"
( set -x; mise upgrade )
