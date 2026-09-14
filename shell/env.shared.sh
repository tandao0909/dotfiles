# Shared shell environment for bash/zsh.

# Guard against sourcing more than once per shell session.
if [ -n "${SHELL_ENV_SHARED_LOADED:-}" ]; then
  return 0 2>/dev/null || exit 0
fi
export SHELL_ENV_SHARED_LOADED=1

path_prepend() {
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$1:$PATH" ;;
  esac
}

path_append() {
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$PATH:$1" ;;
  esac
}

export JAVA_HOME="/usr/lib/jvm/jdk-23.0.1-oracle-x64"
export GOPATH="$HOME/go"
export NVM_DIR="$HOME/.nvm"
export PNPM_HOME="$HOME/.local/share/pnpm"
export BUN_INSTALL="$HOME/.bun"

path_prepend "$HOME/.local/bin"
path_prepend "$JAVA_HOME/bin"
path_prepend "$PNPM_HOME"
path_prepend "$BUN_INSTALL/bin"
path_prepend "$HOME/.turso"
path_prepend "$HOME/.opencode/bin"
path_prepend "/usr/local/go/bin"
path_prepend "$GOPATH/bin"
path_append "$HOME/.pub-cache/bin"

export PATH

# nvm is required for node-based CLIs such as codex/claude.
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
