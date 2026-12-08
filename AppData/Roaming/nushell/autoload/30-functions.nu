def eff [] {
    let file = (fzf --preview 'bat --style=numbers --color=always {}')
    if ($file | is-not-empty) { nvim $file }
}

def n [...args] {
    if ($args | is-empty) { nvim . } else { nvim ...$args }
}

def --env dotfiles [] {
    cd (chezmoi source-path)
}

# Without the trim, `compress foo/` writes foo/.tar.gz inside foo.
def compress [path: string] {
    let target = ($path | str trim --right --char '/')
    tar -czf $"($target).tar.gz" $target
}
