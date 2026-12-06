#!/usr/bin/env bash

# Create synbolic to root directory
for f in .??*; do
    [ "$f" = ".git" ] && continue
    [ "$f" = ".config" ] && continue

    ln -snfv ${PWD}/"$f" ~/
done

# Create synbolic to config directory
for f in .config/??*; do
    ln -snfv ${PWD}/"$f" ~/.config
done
