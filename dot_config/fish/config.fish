# mise and starship start in conf.d/dev-setup.fish, which dev-setup manages.

set -gx EDITOR nvim
set -gx SUDO_EDITOR nvim
# ansi uses the terminal's 16 colors, so bat, delta and vivid follow the desktop palette.
set -gx BAT_THEME ansi

if status is-interactive
    zoxide init fish --cmd cd | source
    # fzf before atuin, so atuin takes ctrl-r.
    fzf --fish | source
    atuin init fish | source
    set -gx LS_COLORS (vivid generate ansi)

    alias ls 'eza -lh --group-directories-first --icons=auto'
    alias lsa 'eza -lha --group-directories-first --icons=auto'
    alias lt 'eza --tree --level 3 --long --git --git-ignore --group-directories-first --icons=auto'
    alias lta 'eza --tree --level 3 --long --git --all --group-directories-first --icons=auto'
    alias ff "fzf --preview 'bat --style=numbers --color=always {}'"

    abbr -a g git
    abbr -a gcm git commit -m
    abbr -a gcam git commit -a -m
    abbr -a gcad git commit -a --amend
    abbr -a lg lazygit

    abbr -a cz chezmoi
    abbr -a cze chezmoi edit
    abbr -a czd chezmoi diff
    abbr -a cza chezmoi apply
    abbr -a czad chezmoi add
    abbr -a czu chezmoi update
    abbr -a czcd chezmoi cd
    abbr -a czs chezmoi status

    abbr -a decompress tar -xzf

    abbr -a build dotnet build -maxcpucount:6 -p:EnableSourceControlManagerQueries=false
end
