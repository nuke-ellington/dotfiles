. "$HOME/Workspace/dotfiles/.profile"
. "$HOME/Workspace/dotfiles/.shrc"

setopt auto_cd prompt_subst
HISTSIZE=20000
SAVEHIST=20000
setopt HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE

typeset -U path PATH
path=("$VOLTA_HOME/bin" "$PNPM_HOME" $path)
export PATH

if [[ -d "$HOME/.zsh" ]]; then
    fpath=("$HOME/.zsh" $fpath)
fi
if [[ -d "$HOME/.docker/completions" ]]; then
    fpath=("$HOME/.docker/completions" $fpath)
fi

autoload -Uz compinit
compinit -d "${ZDOTDIR:-$HOME}/.zcompdump"

if (( $+commands[ng] )); then
    function _ng_lazy_completion() {
        local completion_function completion_script
        if ! completion_script=$(command ng completion script); then
            return 1
        fi
        if ! eval "$completion_script"; then
            compdef _ng_lazy_completion ng
            return 1
        fi
        completion_function=${_comps[ng]}
        if [[ -n "$completion_function" &&
            "$completion_function" != _ng_lazy_completion ]] &&
            (( $+functions[$completion_function] )); then
            unfunction _ng_lazy_completion
            "$completion_function" "$@"
        else
            compdef _ng_lazy_completion ng
            return 1
        fi
    }
    compdef _ng_lazy_completion ng
fi

prompt='%F{yellow}%W %*%f %F{green}%1~%f %F{yellow}$(get_branch_name)%f> '

if [[ -t 0 ]]; then
    GPG_TTY=$(tty 2>/dev/null) && [[ -n "$GPG_TTY" ]] && export GPG_TTY
fi
