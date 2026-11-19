unalias -a

PS1='\D{%m-%d %H:%M} \w $(git branch --show-current 2>/dev/null)\n\$ '

source "$HOME/.shellrc"
