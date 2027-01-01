#!/bin/bash

set -euo pipefail

## -- Formulae. Every one of these ships as a bottle, so Homebrew pours a
## -- prebuilt binary instead of compiling from source.
SOFTWARE=(
    bat        # cat(1) clone with syntax highlighting and Git integration
    eza        # modern, maintained replacement for ls
    fd         # simple, fast and user-friendly alternative to find
    fzf        # command-line fuzzy finder written in Go
    gh         # GitHub command-line tool
    starship   # cross-shell prompt for astronauts
    zoxide     # shell extension to navigate your filesystem faster
    bun        # open-source, cross-platform JavaScript runtime environment
    pnpm       # fast, disk space efficient package manager
    python     # interpreted, interactive, object-oriented programming language
    rust       # safe, concurrent, practical language
    mole       # deep clean and optimize your Mac
    graalvm    # JDK distribution with Graal compiler and Native Image
    gradle     # Open-source build automation tool based on the Groovy and Kotlin DSL

)

## -- Casks. Desktop apps arrive as installers rather than bottles, so they
## -- get a different list, a different check and a different install command.
CASKS=(
    appcleaner                          # application uninstaller
    firefox@developer-edition           # Mozilla Firefox Developer Edition
    openlogi                            # local-first alternative to Logitech Options+ for HID++ devices
    ghostty                             # Terminal emulator that uses platform-native UI and GPU acceleration
    rustdesk                            # Open-Source Teamviewer Alternative
    spotify                             # music streaming service
    visual-studio-code@insiders         # Microsoft Visual Studio Code Insiders, VS Code Insiders
    font-ioskeley-mono-term-nerd-font   # Iosevka-based terminal typeface with Nerd Fonts icons
)

## -- Print a line, whatever it contains
say() {
    printf '%s\n' "$*"
}

## -- Is this formula or cask already on the shelf?
is_installed() {
    if [ "$1" = "formula" ]; then
        brew list --formula "$2" >/dev/null 2>&1
    else
        brew list --cask "$2" >/dev/null 2>&1
    fi
}

## -- Pour one item, with the right incantation for its kind
install_item() {
    if [ "$1" = "formula" ]; then
        brew install "$2"
    else
        brew install --cask "$2"
    fi
}

## -- Bail out early if there is no bartender
if ! command -v brew >/dev/null 2>&1; then
    say "-- Homebrew is not installed. Nothing to pour."
    exit 1
fi

say ""
say "-- Pouring ${#SOFTWARE[@]} bottles and ${#CASKS[@]} casks from Homebrew"
say ""

poured=0
already=0
failed=0
failures=()

pour() {
    local kind="$1" name="$2"

    if is_installed "$kind" "$name"; then
        say "   - ${name} is already here"
        already=$((already + 1))
        return 0
    fi

    if install_item "$kind" "$name"; then
        say "   + ${name} poured"
        poured=$((poured + 1))
    else
        say "   x ${name} refused to pour"
        failed=$((failed + 1))
        failures+=("$name")
    fi
}

for formula in "${SOFTWARE[@]}"; do
    pour formula "$formula"
done

for cask in "${CASKS[@]}"; do
    pour cask "$cask"
done

say ""
say "-- Summary: ${poured} poured, ${already} already here, ${failed} failed"

if [ "$failed" -gt 0 ]; then
    say "-- Try these by hand: ${failures[*]}"
    exit 1
fi

say "-- All bottles are on the shelf."
