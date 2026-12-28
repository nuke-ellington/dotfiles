export ANDROID_HOME="$HOME/Library/Android/sdk"
if [ -d "$ANDROID_HOME/platform-tools" ]; then
    case ":${PATH-}:" in
        *":$ANDROID_HOME/platform-tools:"*) ;;
        *) PATH="${PATH:+$PATH:}$ANDROID_HOME/platform-tools" ;;
    esac
fi

export MYVIMRC="$HOME/Workspace/dotfiles/.vimrc"
export VIMINIT=":source $MYVIMRC"

export PNPM_HOME="${PNPM_HOME:-$HOME/Library/pnpm}"
case ":${PATH-}:" in
    *":$PNPM_HOME:"*) ;;
    *) PATH="$PNPM_HOME${PATH:+:$PATH}" ;;
esac

case ":${PATH-}:" in
    *":$HOME/bin:"*) ;;
    *) PATH="${PATH:+$PATH:}$HOME/bin" ;;
esac

export VOLTA_HOME="${VOLTA_HOME:-$HOME/.volta}"

if [ -n "${BASH_VERSION-}" ]; then
    case "$-" in
        *i*) . "$HOME/Workspace/dotfiles/.bashrc" ;;
    esac
fi
