# Powerlevel10k instant prompt — doit être en premier
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# oh-my-zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git z docker)
source "$ZSH/oh-my-zsh.sh"

# mise activation (runtimes gérés)
eval "$(mise activate zsh)"

# Config p10k (générer avec : p10k configure)
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
