#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
# Starship prompt (Glassy theme)
export PATH="/home/quocdai210/.local/bin:$PATH"
if [[ "$TERM" != "dumb" ]] && command -v starship &> /dev/null; then
    eval "$(starship init bash)"
else
    PS1='[\u@\h \W]\$ '
fi

# Chan thong bao broadcast khi tat may
alias systemctl='systemctl --no-wall'
alias reboot='systemctl reboot --no-wall'
alias poweroff='systemctl poweroff --no-wall'
alias shutdown='/usr/bin/shutdown --no-wall'

# Java 17 for J2EE / Spring Boot compatibility
export JAVA_HOME="/home/quocdai210/.jdks/jdk-17.0.20.1+1"
export PATH="$JAVA_HOME/bin:$PATH"

# dotnetup: begin
if [ -x '/home/quocdai210/.dotnetup/dotnetup' ]; then
    eval "$('/home/quocdai210/.dotnetup/dotnetup' env script --shell bash --dotnet --dotnetup)"
fi
# dotnetup: end
