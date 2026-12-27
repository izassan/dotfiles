function change_repository(){
    if ! command -v fzf >/dev/null 2>&1; then
        echo "not found fzf command"
        return
    fi

    if ! command -v ghq >/dev/null 2>&1; then
        echo "not found ghq command"
        return
    fi
    cd $(ghq list --full-path | fzf)
}
zle -N change_repository change_repository
