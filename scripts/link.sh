#!/bin/bash

set -euo pipefail

## -- Get the absolute path of the dotfiles location
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

## -- Create the folders
mkdir -p "$HOME/.config"
mkdir -p "$HOME/.config/ghostty"
mkdir -p "$HOME/.config/rex/themes"
mkdir -p "$HOME/.config/helix"
mkdir -p "$HOME/.config/mole"
mkdir -p "$HOME/.config/zed"

## -- Link a source file, reporting whether it worked
link_item() {
    local label="$1"
    local source="$2"
    local destination="$3"

    if ln -sfn "$source" "$destination"; then
        echo "-- Linked $label."
    else
        echo "-- Failed to link $label!"
    fi
}

## -- Starship Configuration
link_item "Starship configuration" \
    "$DOTFILES/.config/starship.toml" \
    "$HOME/.config/starship.toml"

## -- Ghostty Configuration
if [ -d "/Applications/Ghostty.app" ] || [ -d "$HOME/Applications/Ghostty.app" ]; then
    link_item "Ghostty configuration" \
        "$DOTFILES/.config/ghostty/config" \
        "$HOME/.config/ghostty/config"
else
    echo "-- Skipping Ghostty. Not installed!"
fi

## -- Rex Configuration
if [ -d "/Applications/Rex.app" ] || command -v rex >/dev/null 2>&1; then
    REX_THEMES=(
        tokyo-night
        tokyo-night-day
    )

    for theme in "${REX_THEMES[@]}"; do
        link_item "Rex theme '$theme'" \
            "$DOTFILES/.config/rex/themes/$theme" \
            "$HOME/.config/rex/themes/$theme"
    done

    link_item "Rex configuration" \
        "$DOTFILES/.config/rex/init.lua" \
        "$HOME/.config/rex/init.lua"
else
    echo "-- Skipping Rex. Not installed!"
fi

## -- Helix Configuration
link_item "Helix configuration" \
    "$DOTFILES/.config/helix/config.toml" \
    "$HOME/.config/helix/config.toml"

## -- mole Configuration
link_item "Mole whitelist" \
    "$DOTFILES/.config/mole/whitelist" \
    "$HOME/.config/mole/whitelist"

## -- .zshrc file
link_item ".zshrc" \
    "$DOTFILES/.zshrc" \
    "$HOME/.zshrc"

## -- Zed Configuration
if [ -d "/Applications/Zed.app" ] || [ -d "$HOME/Applications/Zed.app" ]; then
    link_item "Zed settings" \
        "$DOTFILES/.config/zed/settings.json" \
        "$HOME/.config/zed/settings.json"
else
    echo "-- Skipping Zed. Not installed!"
fi

## -- Visual Studio Code Insiders Configuration
if [ -d "/Applications/Visual Studio Code - Insiders.app" ] || [ -d "$HOME/Applications/Visual Studio Code - Insiders.app" ]; then
    mkdir -p "$HOME/Library/Application Support/Code - Insiders/User"
    link_item "Visual Studio Code Insiders settings" \
        "$DOTFILES/Code - Insiders/User/settings.json" \
        "$HOME/Library/Application Support/Code - Insiders/User/settings.json"
else
    echo "-- Skipping Visual Studio Code Insiders. Not installed!"
fi
