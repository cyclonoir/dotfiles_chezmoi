function cx --description 'Clear the screen and scrollback, then start Claude Code'
    # Unlike `clear`, this also clears the scrollback.
    printf '\e[2J\e[3J\e[H'
    claude --allow-dangerously-skip-permissions
end
