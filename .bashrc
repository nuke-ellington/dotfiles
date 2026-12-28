case $- in
    *i*) ;;
    *) return ;;
esac

. "$HOME/Workspace/dotfiles/.shrc"

export VOLTA_HOME="${VOLTA_HOME:-$HOME/.volta}"
_dotfiles_volta_bin="$VOLTA_HOME/bin"
_dotfiles_path=
_dotfiles_path_has_entry=
_dotfiles_path_remaining=${PATH-}
while :; do
    case $_dotfiles_path_remaining in
        *:*)
            _dotfiles_path_entry=${_dotfiles_path_remaining%%:*}
            _dotfiles_path_remaining=${_dotfiles_path_remaining#*:}
            _dotfiles_path_more=1
            ;;
        *)
            _dotfiles_path_entry=$_dotfiles_path_remaining
            _dotfiles_path_more=0
            ;;
    esac
    if [[ $_dotfiles_path_entry != "$_dotfiles_volta_bin" ]]; then
        if [[ -n $_dotfiles_path_has_entry ]]; then
            _dotfiles_path+=:
        fi
        _dotfiles_path+=$_dotfiles_path_entry
        _dotfiles_path_has_entry=1
    fi
    [[ $_dotfiles_path_more -eq 1 ]] || break
done
PATH=$_dotfiles_volta_bin
if [[ -n $_dotfiles_path_has_entry ]]; then
    PATH+=":$_dotfiles_path"
fi
export PATH
unset _dotfiles_volta_bin _dotfiles_path _dotfiles_path_has_entry
unset _dotfiles_path_remaining _dotfiles_path_entry _dotfiles_path_more

HISTCONTROL=ignoreboth:erasedups
HISTSIZE=10000
HISTFILESIZE=20000

GREEN="\[$(tput setaf 2 2>/dev/null)\]"
GOLD="\[$(tput setaf 3 2>/dev/null)\]"
RESET="\[$(tput sgr0 2>/dev/null)\]"
PS1="${GOLD}\A${RESET} ${GREEN}\w${RESET} ${GOLD}\$(get_branch_name)${RESET}> "

if [ -t 0 ]; then
    GPG_TTY=$(tty 2>/dev/null) && [ -n "$GPG_TTY" ] && export GPG_TTY
fi
