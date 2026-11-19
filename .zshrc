unalias -a

autoload -Uz vcs_info
autoload -Uz compinit

compinit

zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' stagedstr "%F{green}!%f"
zstyle ':vcs_info:git:*' unstagedstr "%F{red}+%f"
zstyle ':vcs_info:*' formats "%c%u%b "
zstyle ':vcs_info:*' actionformats '[%b|%a]'

precmd () {
  vcs_info
  PROMPT="%D{%m-%d %H:%M} %~ ${vcs_info_msg_0_}
$ "
}

source "$HOME/.shellrc"
