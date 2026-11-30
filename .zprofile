# ~/.zprofile
# Sourced for login shells. Handles system-level setup and env vars.
# macOS path helper (if exists)
if [ -x /usr/libexec/path_helper ]; then
    PATH=""
    eval `/usr/libexec/path_helper -s`
    export PATH="$HOME/.local/bin:$PATH"
fi

# Homebrew must be first for macOS
if [[ "$(uname -sr)" == Darwin* ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi


# Cargo/Rust setup
if [ -f "$HOME/.cargo/env" ]; then
    . "$HOME/.cargo/env"
fi

# OS-Specific Settings
case "$(uname -sr)" in
    Darwin*)
        # Development tools
        export NVM_DIR="$HOME/.nvm"
        [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
        [ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"
        
        # Compiler flags
        export LDFLAGS="-L/opt/homebrew/opt/libomp/lib"
        export CPPFLAGS="-I/opt/homebrew/opt/libomp/include"
        
        # Tool paths
        export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
        export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"
        export PATH="$PATH:/Users/$USER/Library/Application Support/JetBrains/Toolbox/scripts"

        if [ -d "/Applications/Emacs.app/Contents/MacOS/bin" ]; then
          export PATH="/Applications/Emacs.app/Contents/MacOS/bin:$PATH"
          alias emacs="emacs -nw"
        fi
        # Added by Antigravity
        export PATH="/Users/ianquah/.antigravity/antigravity/bin:$PATH"
        # Added by Antigravity CLI installer
        export PATH="/Users/ianquah/.local/bin:$PATH"
        ;;
    Linux*)
        # Added by Antigravity CLI installer
        export PATH="/home/iq/.local/bin:$PATH"
        ;;
esac

export FZF_DEFAULT_OPTS='--height 40% --tmux center,80% --layout reverse --border top'
show_file_or_dir_preview="if [ -d {} ]; then eza --tree --color=always {} | head -200; else bat -n --color=always --line-range :500 {}; fi"

export FZF_CTRL_T_OPTS="--preview '$show_file_or_dir_preview'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

# Advanced customization of fzf options via _fzf_comprun function
# - The first argument to the function is the name of the command.
# - You should make sure to pass the rest of the arguments to fzf.
_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd)           fzf --preview 'eza --tree --color=always {} | head -200' "$@" ;;
    export|unset) fzf --preview "eval 'echo ${}'"         "$@" ;;
    ssh)          fzf --preview 'dig {}'                   "$@" ;;
    *)            fzf --preview "$show_file_or_dir_preview" "$@" ;;
  esac
}
# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

