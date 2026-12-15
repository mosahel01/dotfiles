# CachyOS defaults
source /usr/share/cachyos-fish-config/cachyos-config.fish

# Custom configuration
source ~/.config/fish/exports.fish
source ~/.config/fish/aliases.fish
source ~/.config/fish/functions.fish

# Vim keybindings
fish_vi_key_bindings

# Escape delay
set -g fish_escape_delay_ms 10

# Cursor shapes
set -g fish_cursor_default block
set -g fish_cursor_visual block
set -g fish_cursor_insert line
set -g fish_cursor_replace_one underscore

# Edit command in Neovim
bind -M default v edit_command_buffer
