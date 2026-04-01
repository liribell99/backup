# List
alias ls='eza -T --level=1 --color=always --icons=always'
alias la='eza -a --icons=always'
alias ll='eza -l -a --icons=always --no-time'
alias lst='eza -T --level=2 --color=always --icons=always'
alias lsf='eza -f -a --color=always --icons=always'
alias lstd='eza -D -T --level=2 --color=always --icons=always'
alias tree='eza -T --level=3 --color=always --icons=always'
alias l.='eza --color=always --icons=always | egrep "^\."'
alias l.='eza --color=always --icons=always --group-directories-first ../' # ls on the PARENT directory
alias l..='eza -al --color=always --group-directories-first ../../' # ls on directory 2 levels up
alias l...='eza -al --color=always --group-directories-first ../../../' # ls on directory 3 levels up

alias ..='cd ..'
alias ...='cd ../..'
alias .='cd ~'
alias cd='z'

# Other
alias src='clear && source ~/.config/fish/config.fish'
alias cls='clear'
alias clr='clear'
alias c='clear'
alias q='exit'
alias s='pacman -Ss'
alias i='sudo pacman -S'

alias find='nvim $(fzf --preview="bat --color always {}")'

# nvim
alias nv='nvim'
alias nvm='nvim'
alias open='nvim .'
alias vi='nvim'

# git alias
alias add='git add .'
alias clone='git clone'
alias cloned='git clone --depth=1'
alias branch='git branch -M main'
alias commit='git commit -m'
alias push='git push'
alias pushm='git push -u origin main'
alias pusho='git push origin'
alias pull='git pull'
alias info='git_info'

alias ff='cls && fastfetch'
alias sys='btop'
alias clock='tty-clock -c -t -D -s'

alias mkdir='mkdir -pv'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias cat='bat'

alias fzf='fzf --preview "bat --style=numbers --color=always --line-range :500 {}"'
alias exe='chmod +x'

# Language
alias zbuild="zig build"
alias zb="zig build"
