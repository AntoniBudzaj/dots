# check if wsl2
if grep -qi microsoft /proc/version 2>/dev/null; then
  echo "Running in WSL"
  mkdir -p /mnt/g
  sudo mount -t drvfs G: /mnt/g
fi

# antigen init
source /home/$USER/antigen.zsh

# antigen plugins
antigen bundle zsh-users/zsh-syntax-highlighting
antigen bundle zsh-users/zsh-autosuggestions

# Lines configured by zsh-newuser-install
HISTFILE=$HOME/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/$USER/.zshrc'

# completion
autoload -Uz compinit
typeset -i updated_at=$(date +'%j' -r ~/.zcompdump 2>/dev/null || stat -f '%Sm' -t '%j' ~/.zcompdump 2>/dev/null)
if [ $(date +'%j') != $updated_at ]; then
  compinit -i
else
  compinit -C -i
fi

setopt correct_all # autocorrect commands
setopt auto_cd # cd by typing directory name if it's not a command
setopt auto_list # automatically list choices on ambiguous completion
setopt auto_menu # automatically use menu completion
setopt always_to_end # move cursor to end if word had one match

# aliases
alias la="ls -al"
alias cdwin="cd /mnt/c/Users/Antbu"
alias cdlin="cd /home/$USER"
alias cdg="cd /mnt/g/My Drive"
alias open="explorer.exe ."
alias nvims="nvim -S ~/.nvim-session.vim"
alias gp="git pull"
alias gP="git push"
alias sshserwerl="ssh admin@DESKTOP-UC7F5HA"
alias cluster-run-mock="./mock-server -proxy -realoc https://clusters.dev.antmicro.com ../specs/spec.json"
alias gdrive="/home/$USER/Desktop/Gdrive"
alias studia="/home/$USER/Desktop/Gdrive/Studia"
alias lg='lazygit'
alias dockerrmc="docker container rm $(docker ps -a -q)"
alias tmuxs="tmux attach \; choose-tree -Zs"
alias dotpull="(cd ~/.config && git pull)"
alias dotstatus="(cd ~/.config && git status)"

dotcommit() {
  [ -z "$*" ] && { echo "usage: dotcommit <message>" >&2; return 1; }
  (cd ~/.config && git commit -am "$*" && git push)
}

#binds
bindkey "^[[1;5C" forward-word   # Ctrl+Right
bindkey "^[[1;5D" backward-word  # Ctrl+Left
bindkey "^[[3~" delete-char       # Delete key

#env variables
export PATH="$PATH:/home/$USER/.dotnet/tools"

antigen apply 

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"


# >>> Codex installer >>>
export PATH="/home/$USER/.local/bin:$PATH"
# <<< Codex installer <<<


export PATH="$PATH:/home/$USER/.cargo/bin"

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"


export PATH="$PATH:/home/$USER/.config/scripts"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/home/$USER/.lmstudio/bin"
# End of LM Studio CLI section

# Load Angular CLI autocompletion.
#source <(ng completion script)


# nvm
export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

#omp
export PATH="/home/abudzaj/.cache/.bun/bin:$PATH"
