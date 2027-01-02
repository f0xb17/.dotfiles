# .dotfiles

My personal dotfiles for macOS. The repo keeps shell, prompt, terminal, editor,
and app settings in one place. Two scripts install the software and link the
configuration files into your home folder.

## What is in the repo

| Path | Purpose |
| --- | --- |
| `.zshrc` | Zsh shell setup: [Zinit](https://github.com/zdharma-continuum/zinit) with plugins, history options, aliases, `PATH` entries, and tool startup for `fzf`, `zoxide`, and `starship`. |
| `scripts/brew.sh` | Installs the Homebrew formulae and casks used by this setup. |
| `scripts/link.sh` | Links the config files in this repo into `$HOME` with symlinks. |
| `.config/starship.toml` | Starship prompt symbols and settings. |
| `.config/ghostty/config` | Ghostty terminal: font, Tokyo Night theme, window blur, and keybinds. |
| `.config/rex/` | Rex terminal setup: `init.lua` action and the Tokyo Night themes. |
| `.config/helix/config.toml` | Helix editor settings. |
| `.config/zed/settings.json` | Zed editor settings. |
| `.config/mole/whitelist` | Folders that Mole keeps out of cleanup. |
| `Code - Insiders/User/settings.json` | Visual Studio Code Insiders settings. |

## Requirements

- macOS
- [Homebrew](https://brew.sh)
- Git (needed by Zinit to download itself and its plugins)

## How to use it

### 1. Install the software

```sh
bash scripts/brew.sh
```

This installs these formulae:

`bat`, `eza`, `fd`, `fzf`, `gh`, `starship`, `zoxide`, `bun`, `pnpm`,
`python`, `rust`, `mole`, `graalvm`, `gradle`

And these casks:

`appcleaner`, `firefox@developer-edition`, `openlogi`, `ghostty`,
`rustdesk`, `spotify`, `visual-studio-code@insiders`,
`font-ioskeley-mono-term-nerd-font`

Items that are already installed are skipped. Failures are listed at the end
of the run.

### 2. Link the configuration files

```sh
bash scripts/link.sh
```

This script:

- Creates the needed folders in `~/.config`.
- Links the config files into place with `ln -sfn`. An existing file at the
  target path is replaced. Back up any files you want to keep first.
- Links `~/.zshrc` to `.zshrc` in this repo.
- Links settings for Ghostty, Rex, Zed, and VS Code Insiders only when that
  app is installed. Otherwise it skips the app and prints a message.

### 3. Start a new shell

Open a new terminal or run:

```sh
exec zsh
```

On the first start, Zinit downloads itself and the plugins it needs.

## Notes

- The `.zshrc` file sets `JAVA_HOME` to GraalVM and `GRADLE_HOME` to Gradle
  through `brew --prefix`, so both formula names must be installed.
- The `rr` alias runs `rex config reload && rex do apply_config`. Rex applies
  settings only when you run this action, not when `init.lua` loads.
- `dot` jumps to the dotfiles folder (`~/.dotfiles`). Move the repo there if
  you want that alias to work.
- Some settings use the `MonoLisa` font (Zed and Rex) and the
  `IoskeleyMonoTerm Nerd Font` font (Ghostty and VS Code Insiders). Install
  those fonts for the intended look.

## License

MIT. See [LICENSE](LICENSE).
