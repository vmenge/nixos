cdx() {
    local git_dir common_dir git_permissions
    local -a permissions

    if git_dir=$(git rev-parse --absolute-git-dir 2>/dev/null); then
        common_dir=$(git rev-parse --path-format=absolute --git-common-dir) || return

        git_permissions=$(jq -nr --arg dir "$git_dir" --arg common "$common_dir" '
            [$dir, $common] | unique
            | map((@json) + " = \"write\"")
            | "{" + join(", ") + "}"
        ') || return

        permissions+=(
            -c 'default_permissions="cdx-git"'
            -c 'permissions.cdx-git.extends="cdx"'
            -c "permissions.cdx-git.filesystem=$git_permissions"
        )
    else
        printf '%s\n' 'cdx: Git discovery failed; starting without additional Git metadata access.' >&2
    fi

    command codex -C "$PWD" --profile cdx \
        --ask-for-approval never \
        "${permissions[@]}" \
        "$@"
}

compdef _codex cdx=codex
