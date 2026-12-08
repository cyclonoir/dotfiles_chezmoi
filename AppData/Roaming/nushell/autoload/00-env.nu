$env.EDITOR = "nvim"

# Tools for refresh-tool-init to skip, such as "atuin" to keep nushell's ctrl-r.
$env.NU_TOOL_INIT_SKIP = []

# CARAPACE_BRIDGES stays unset, because bridging starts a zsh, fish or bash
# process on demand, which is slow on Windows.
