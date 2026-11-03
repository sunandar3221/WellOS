# ~/.bashrc for WellOS Linux
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@wellos \W]\$ '

# Launch fastfetch on terminal open
if command -v fastfetch >/dev/null 2>&1; then
    fastfetch
fi
