function compress --argument-names src --description 'Archive a file or directory to <name>.tar.gz beside it'
    # Without this, `compress foo/` writes foo/.tar.gz inside foo.
    set -l target (string trim --right --chars / -- $src)
    tar -czf $target.tar.gz $target
end
