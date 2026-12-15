function showpath
    printf '%s\n' $PATH
end

function hg
    history | rg -- $argv
end

function lg
    eza -al --icons=always | rg -- $argv
end

function y
    set -l tmp (mktemp -t "yazi-cwd.XXXXXX")
    command yazi $argv --cwd-file="$tmp"

    if test -f "$tmp"
        set -l cwd (string collect < "$tmp")

        if test -n "$cwd" -a "$cwd" != "$PWD" -a -d "$cwd"
            cd -- "$cwd"
        end
    end

    rm -f -- "$tmp"
end

function pacclean
    set -l orphans (pacman -Qtdq)

    if test -n "$orphans"
        echo "removing orphans: $orphans"
        sudo pacman -Rns $orphans
    else
        echo "no orphan packages to remove."
    end
end

function compress
    if test (count $argv) -eq 0
        echo "Usage: compress <directory>"
        return 1
    end

    set -l target (string trim -r -c '/' -- $argv[1])
    tar -czf "$target.tar.gz" "$target"
end

function extract
    if test (count $argv) -eq 0
        echo "Usage: extract <file>"
        return 1
    end

    set -l file $argv[1]

    if not test -f "$file"
        echo "'$file' is not a valid file"
        return 1
    end

    switch "$file"
        case '*.tar.bz2'
            tar xjf "$file"
        case '*.tar.gz'
            tar xzf "$file"
        case '*.bz2'
            bunzip2 "$file"
        case '*.rar'
            unrar e "$file"
        case '*.gz'
            gunzip "$file"
        case '*.tar'
            tar xf "$file"
        case '*.tbz2'
            tar xjf "$file"
        case '*.tgz'
            tar xzf "$file"
        case '*.zip'
            unzip "$file"
        case '*.Z'
            uncompress "$file"
        case '*.7z'
            7z x "$file"
        case '*'
            echo "'$file' cannot be extracted via extract()"
            return 1
    end
end
