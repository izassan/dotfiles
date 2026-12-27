function output-left-prompt() {
    local dir="%F{11}%~%f"
    local next="%F{%(?.15.1)}❯%f "
    echo -e "\n${user}${dir}\n${next}"
}

function output-right-prompt() {
    local time="%F{242}%T%f"
    echo "${time}"
}

export PROMPT=$(output-left-prompt)
export RPROMPT=$(output-right-prompt)

unset -f output-left-prompt
unset -f output-right-prompt
