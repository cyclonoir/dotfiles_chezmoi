# Tool integrations are generated once into $nu.data-dir/vendor/autoload/, not
# at every startup, which would spawn a process per tool. Run refresh-tool-init
# after upgrading a tool.

def tool-init-specs [] {
    {
        starship: {|| starship init nu }
        zoxide: {|| zoxide init --cmd cd nushell }
        carapace: {|| carapace _carapace nushell }
        mise: {|| ^mise activate nu }
        atuin: {|| atuin init nu }
        vivid: {|| $"$env.LS_COLORS = '(vivid generate ansi | str trim)'" }
    }
}

def vendor-autoload-dir [] {
    $nu.data-dir | path join "vendor" "autoload"
}

# Write init scripts for the installed tools, and delete those of missing or skipped ones.
def refresh-tool-init [] {
    let dir = (vendor-autoload-dir)
    mkdir $dir
    let specs = (tool-init-specs)
    let skip = ($env.NU_TOOL_INIT_SKIP? | default [])

    for name in ($specs | columns) {
        let target = ($dir | path join $"($name).nu")
        if ($name in $skip) {
            if ($target | path exists) {
                rm --force $target
                print $"  removed ($name).nu \(skipped on this machine)"
            }
            continue
        }
        if (which $name | is-empty) {
            if ($target | path exists) {
                rm --force $target
                print $"  removed ($name).nu \(no longer installed)"
            }
            continue
        }
        do ($specs | get $name) | save --force $target
        print $"  wrote ($name).nu"
    }

    print "Restart nushell to pick up the changes."
}

if (vendor-autoload-dir | path exists | $in == false) {
    print "nushell: no tool integrations generated yet — run `refresh-tool-init`"
}
