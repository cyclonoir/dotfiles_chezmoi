# dotfiles

My [chezmoi](https://www.chezmoi.io/) dotfiles for Linux and Windows: fish, nushell, Neovim (LazyVim), foot, WezTerm, git and SSH.
SSH keys and work-only files are encrypted with age.

## New machine

On Ubuntu, the `dotfiles` step of [dev-setup](https://github.com/cyclonoir/dev-setup) applies them.
Elsewhere, install chezmoi and run:

```sh
chezmoi init --apply cyclonoir/dotfiles_chezmoi
chezmoi git remote set-url origin git@personal.github.com:cyclonoir/dotfiles_chezmoi.git
```

`chezmoi init` asks whether this is a work machine.
The first apply asks once for the age passphrase.
The second command lets you push over SSH, through the `personal.github.com` host from these dotfiles' SSH config.
