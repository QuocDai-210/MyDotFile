#
# ~/.bash_profile
#

[[ -f ~/.bashrc ]] && . ~/.bashrc


# Added by Antigravity CLI installer
export PATH="/home/quocdai210/.local/bin:$PATH"

# dotnetup: begin
if [ -x '/home/quocdai210/.dotnetup/dotnetup' ]; then
    eval "$('/home/quocdai210/.dotnetup/dotnetup' env script --shell bash --dotnet --dotnetup)"
fi
# dotnetup: end
