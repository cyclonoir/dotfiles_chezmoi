# One field at a time, because replacing $env.config.history would drop
# nushell's defaults for the rest.
$env.config.history.file_format = "sqlite"
$env.config.history.max_size = 5_000_000
$env.config.history.sync_on_enter = true
$env.config.history.isolation = false

# `++=`, not `=`, which would drop nushell's own keybindings.
$env.config.keybindings ++= [
    {
        name: fzf_fuzzy_search
        modifier: control
        keycode: char_t
        mode: [emacs vi_normal vi_insert]
        event: {
            send: executehostcommand
            cmd: "fzf --height 40% | commandline edit --insert $in"
        }
    }
]
