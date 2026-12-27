[ -r ~/.config/zsh/zshrc_local_before.zsh ] && source ~/.config/zsh/zshrc_local_before.zsh


source $XDG_CONFIG_HOME/zsh/zplug.zsh
source $XDG_CONFIG_HOME/zsh/functions.zsh
source $XDG_CONFIG_HOME/zsh/alias.zsh
source $XDG_CONFIG_HOME/zsh/prompt.zsh


autoload -Uz colors && colors
autoload -Uz add-zsh-hook


bindkey -v
bindkey '^g' change_repository


setopt auto_cd
setopt auto_pushd
setopt pushd_ignore_dups
setopt correct
setopt prompt_subst
setopt appendhistory
setopt share_history
setopt hist_ignore_all_dups
setopt inc_append_history
setopt extended_history

[ -r ~/.config/zsh/zshrc_local_after.zsh ] && source ~/.config/zsh/zshrc_local_after.zsh || true
