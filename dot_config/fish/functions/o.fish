function o --wraps xdg-open --description 'Open files or URLs in their default app'
    # xdg-open's handlers write to stderr even on success, into the middle of the prompt.
    xdg-open $argv 2>/dev/null
end
