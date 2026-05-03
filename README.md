# zsh-cursor-overwrite-indicator

Show the terminal cursor as a block while ZLE is in overwrite mode, and as a bar
while ZLE is in insert mode.

Repeated sourcing reapplies the setup. Existing ZLE hook entries from this
plugin are removed before they are added again, so reloads do not accumulate
duplicate hooks.

## Installation

Use any zsh plugin manager that loads `*.plugin.zsh` files from a repository.

### zinit

Add this to `~/.zshrc`:

```zsh
zinit light https://github.com/luckyabsoluter/zsh-cursor-overwrite-indicator
```

### antidote

Add this to your antidote plugins file:

```zsh
luckyabsoluter/zsh-cursor-overwrite-indicator
```

### Manual

Clone the repository once:

```zsh
git clone https://github.com/luckyabsoluter/zsh-cursor-overwrite-indicator.git \
  ${ZSH_CUSTOM:-~/.zsh}/plugins/zsh-cursor-overwrite-indicator
```

Then add this to `~/.zshrc`:

```zsh
source ${ZSH_CUSTOM:-~/.zsh}/plugins/zsh-cursor-overwrite-indicator/zsh-cursor-overwrite-indicator.plugin.zsh
```

## Requirements

- zsh with ZLE
- A terminal that supports DECSCUSR cursor shape escape sequences
