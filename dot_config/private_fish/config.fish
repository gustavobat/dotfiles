# Fish configs
set -g fish_greeting ""
set -g fish_key_bindings fish_vi_key_bindings

# Custom greeting to show missing tools
function fish_greeting
    set_color green
    echo "Welcome to Fish! 🐟"
    set_color normal

    set -l missing_tools
    set -l recommended_tools fd bat rg eza zoxide nvim delta

    for tool in $recommended_tools
        if not command -q $tool
            set -a missing_tools $tool
        end
    end

    if test (count $missing_tools) -gt 0
        set_color yellow
        echo ""
        echo "⚠️ Missing recommended tools:"
        for tool in $missing_tools
            echo "   - $tool"
        end
        echo ""
        echo "Consider installing them for a better experience"
        set_color normal
    end
end

# Do not add trivial commands to fish history
function fish_should_add_to_history
    for cmd in cd ls exa cat rm
       string match -qr "^$cmd" -- $argv; and return 1
    end
    return 0
end

# Initialize z and starship
zoxide init fish | source
starship init fish | source

# Better defaults
alias rm="rm -i"
alias cp="cp -i"
alias mv="mv -i"
alias mkdir="mkdir -p"

# Modern replacements (if installed)
if command -q eza
    alias ls="eza"
    alias ll="eza -l"
    alias la="eza -la"
    alias lt="eza --tree"
else if command -q exa
    alias ls="exa"
    alias ll="exa -l"
    alias la="exa -la"
    alias lt="exa --tree"
else
    alias ll="ls -lh"
    alias la="ls -lah"
end

if command -q bat
    alias cat="bat"
end

if command -q rg
    alias grep="rg"
end

if command -q delta
    alias diff="delta"
end

# Aliases

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

# Git
alias glo="git log --oneline"
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gbs="git branch --show-current"
alias gbl="git branch --list"
alias gp="git push"
alias gpf="git push --force-with-lease"

# Helper to edit config files
alias fishcfg="chezmoi edit $HOME/.config/fish/config.fish"
alias fishsrc="source $HOME/.config/fish/config.fish"

# Env vars
for editor in nvim vim vi nano
    if command -q $editor
        set EDITOR $editor
        break
    end
end
