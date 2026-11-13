codexw() {
    CODEX_HOME="$HOME/.codex-tfh" command codex -C "$PWD" "$@"
}

compdef _codex codexw=codex
