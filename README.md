# Machine setup

This repository installs applications, helper scripts and AI skills. Personal settings,
including `~/.zshrc`, are restored separately from Backblaze B2.

## Set up a Mac

Install [Homebrew](https://brew.sh/) and follow the installer’s **Next steps** to add
`brew` to your `PATH`.

**Open a new terminal window** to load the updated `PATH`. In that window, run:

```sh
brew --version
```

Once you see the Homebrew version, clone the repository and run the installer
in the same window:

```sh
git clone https://github.com/andrewapj/machine-setup.git
cd machine-setup
./setup.sh
```

Next, [restore your settings and sign in](macos/README.md#restore-settings-and-sign-in).

Setup copies files, so the installed commands and skills work without the checkout.
To apply changes, rerun `./setup.sh`. It replaces matching commands and skill files
and leaves your dotfiles alone.

## Helper commands

Run commands without the `.sh` extension. Before restoring your shell settings,
use the full path, for example `~/.local/bin/gh-login`.

| Command                      | Purpose                                                         |
| ---------------------------- | --------------------------------------------------------------- |
| `backup [takeout-directory]` | Back up Google Drive, Mac settings and optional Google Takeout. |
| `docker-container-rm`        | Force-remove all Docker containers, including running ones.     |
| `gh-login`                   | Sign in to GitHub and configure Git for HTTPS.                  |
| `kill-port <port>`           | Stop TCP listeners, then force any still listening after 2s.    |
| `update-brew`                | Update Homebrew, upgrade packages and clean up unused files.    |

The restored `~/.zshrc` also provides `java-version <version>` to switch `JAVA_HOME`
in the current shell.

## Repository layout

| Path                               | Contents                             |
| ---------------------------------- | ------------------------------------ |
| [setup.sh](setup.sh)               | Cross-platform setup entry point     |
| [macos/](macos/)                   | Mac setup instructions and installer |
| [macos/Brewfile](macos/Brewfile)   | Homebrew packages and applications   |
| [macos/scripts/](macos/scripts/)   | Mac-specific utilities               |
| [shared/scripts/](shared/scripts/) | Utilities shared across platforms    |
| [skills/](skills/)                 | AI skills installed into OpenCode    |

The root installer and shared scripts use Bash 3.2-compatible syntax. Mac-specific
scripts use Zsh.
