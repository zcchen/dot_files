#!/usr/bin/env zsh

export LANG="en_US.UTF-8"

source ~/.bash/alias.sh
alias zplug="LANGUAGE=en_US.UTF-8 zplug"

MY_SHELL_PATH="/opt/nvim-linux-x86_64/bin:${HOME}/.bash:${HOME}/.local/bin:/snap/bin"
if [[ -z "$(echo ${PATH} | grep ${MY_SHELL_PATH})" ]]; then
    export PATH="${MY_SHELL_PATH}:$PATH"
fi

source ~/.zsh/zplug.zsh


# -------------------------- load my plugins (start) ---------------------------
# For fun
source ${HOME}/.bash/fbi_warning.sh

for f in $(find ${HOME}/.zsh/plugins -iname "*.zsh" -type f); do
    source $f
done

# some basic stuffs
export EDITOR=nvim
export GRAPHIC_EDITOR=gvim
# export GRAPHIC_EDITOR=konsole -e /usr/bin/zsh -c nvim


alias zshrc="${EDITOR} ~/.zshrc"
eval $(thefuck --alias)
# -------------------------- load my plugins (end) -----------------------------

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
# To customize prompt, run `p10k configure` or edit ~/.zsh/conf/p10k-config.zsh.
[[ ! -f ~/.zsh/conf/p10k-config.zsh ]] || source ~/.zsh/conf/p10k-config.zsh
