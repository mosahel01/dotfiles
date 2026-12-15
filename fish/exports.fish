# ENVIRONMENT VARIABLES
set -gx EDITOR nvim
set -gx SUDO_EDITOR nvim
set -gx PYTHONDONTWRITEBYTECODE 1

# PATH
fish_add_path $HOME/bin
fish_add_path $HOME/.local/bin
fish_add_path $HOME/.go/bin
fish_add_path $HOME/.opencode/bin
