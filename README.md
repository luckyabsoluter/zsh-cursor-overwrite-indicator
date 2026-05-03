# zsh-cursor-overwrite-indicator

Show the terminal cursor as a block while ZLE is in overwrite mode, and as a bar
while ZLE is in insert mode.

<img width="40" src="https://github.com/user-attachments/assets/d26cf096-f316-4c22-b63a-0ec67b0ad168" /> <img width="37" src="https://github.com/user-attachments/assets/49f73207-a4fa-4d11-a3f8-b32f9ffcbb4a" /> Insert Mode

<img width="43" src="https://github.com/user-attachments/assets/ea5841ef-fbc1-4057-8ecf-d47d328f4436" /> <img width="36" src="https://github.com/user-attachments/assets/b88cd17d-af04-4fb4-8baa-8f509f3614d4" /> Overwrite Mode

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
