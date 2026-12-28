set -g fish_greeting ""

# --- Monochrome Syntax Highlighting ---
set -g fish_color_normal d0d0d0          # Light gray default text
set -g fish_color_command ffffff --bold  # Stark white for valid commands
set -g fish_color_param a8a8a8           # Medium gray for parameters/flags
set -g fish_color_quote e0e0e0           # Off-white for strings
set -g fish_color_error 767676 --underline # Underlined dim gray for typos
set -g fish_color_autosuggestion 585858  # Subtle dark gray for ghost text
set -g fish_color_operator ffffff        # Bright white for pipes/redirects
set -g fish_color_comment 4e4e4e         # Faded gray for comments

# --- Clean Minimal Aliases (No cluttered icons) ---
alias ls="eza --group-directories-first"
alias ll="eza -la --group-directories-first"
alias tree="eza --tree"
alias cat="bat --theme=Monokai\ Extended\ Origin --style=plain"
alias grep="rg"
alias find="fd"

# --- Config Shortcuts ---
alias hyprconf="nano ~/.config/hypr/hyprland.conf"
alias fishconf="nano ~/.config/fish/config.fish"
alias starconf="nano ~/.config/starship.toml"
alias ffconf="nano ~/.config/fastfetch/config.jsonc"

if status is-interactive
    starship init fish | source
    fastfetch
end

# opencode
fish_add_path /home/niri/.opencode/bin

# Tokyo Night Fish Colors

set -g fish_color_normal c0caf5

set -g fish_color_command 7aa2f7

set -g fish_color_keyword bb9af7

set -g fish_color_quote 9ece6a

set -g fish_color_redirection 7dcfff

set -g fish_color_end ff9e64

set -g fish_color_error f7768e

set -g fish_color_param c0caf5

set -g fish_color_comment 565f89

set -g fish_color_selection --background=292e42

set -g fish_color_search_match --background=292e42

set -g fish_color_operator 9ece6a

set -g fish_color_escape bb9af7

set -g fish_color_autosuggestion 565f89

set -g fish_pager_color_progress 565f89

set -g fish_pager_color_prefix 7dcfff

set -g fish_pager_color_completion c0caf5

set -g fish_pager_color_description 565f89

set -g fish_pager_color_selected_background --background=292e42

# Auto-start Hyprland on tty1

if status is-login; and test (tty) = "/dev/tty1"; and not set -q WAYLAND_DISPLAY

    exec start-hyprland

end
