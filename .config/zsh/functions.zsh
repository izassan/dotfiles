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

function git_switch_interactive(){
    if ! command -v git >/dev/null 2>&1; then
        echo "not found git command"
        return
    fi

    if ! command -v ghq >/dev/null 2>&1; then
        echo "not found ghq command"
        return
    fi
    branch=$(git branch --format='%(refname:short)' | fzf)
    if [[ -n "$branch" ]];then
        git switch $branch
    fi
}
