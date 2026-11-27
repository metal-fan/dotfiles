# -*- shell-script -*-
#
for i in ${XDG_CONFIG_HOME}/zsh/fn/*.zsh; do
  source ${i}
done

# Test if a command exists
require() {
	while (( $# > 0 )); do
		if ! cmd_exist $1; then
			return 1
		fi
		shift
	done
	return 0
}

cmd_exist() {
  (( $# == 1 )) && command -v $1 1>/dev/null 2>&1
}
alias exist='cmd_exist'

# Start Hyprland
start_hypr() {
	export XDG_CURRENT_DESKTOP=Hyprland
	export XDG_SESSION_DESKTOP=Hyprland
	export XDG_SESSION_TYPE=wayland
	export WLR_NO_HARDWARE_CURSORS=1
	export WLR_RENDERER_ALLOW_SOFTWARE=1
	export LIBGL_ALWAYS_SOFTWARE=true
	export GALLIUM_DRIVER=llvmpipe
	Hyprland
}

# Create a directory and go inside
mcd() { 
      mkdir -p "$1" && cd "$1"
}

# Search a file that match string
ffa() {
     find . -type f -name '*'$*'*' -ls
}

ff() {
     find . -type f -name '*'$*'*'
}

ffall() {
	find / -type f -name '*'$*'*'
}

# Search a file with pattern $1 in name and execute $2
fe() {
     find . -type f -name '*'$1'*' -exec "${2:-file}" {} \; ;
}

# swap two files around
swap() {
       local TMPFILE=tmp.$$
       mv "$1" $TMPFILE
       mv "$2" "$1"
       mv $TMPFILE "$2"
}	 


# security function using openssl
genkey() {
    head -c 2048 /dev/random | openssl genrsa -out $*'.pem' -rand - 2048
    openssl rsa -in $*'.pem' -pubout -out $*'.pub.pem'
    chmod 400 $*{,.pub}.key
    printf "\nKey file saved in "$*".pem"
}

# convert film sound from AAC5.1 to AC2
5to2() {
    ffmpeg -i "$1" -map 0 -c copy -c:a libmp3lame -ac 2 -b:a 320k "$2"
}

# convert FLAC sound file into MP3 320 using ffmpeg
flac2mp3() {
    find . -name "*.flac" -exec ffmpeg -i {} -ab 320k {}.mp3 \;
}


### Facilities using fzf filtering command
#

fkill() {
    local pid
    export FZF_DEFAULT_OPTS=" \
            --color=bg+:#313244,bg:#1E1E2E,spinner:#F5E0DC,hl:#F38BA8 \
            --color=fg:#CDD6F4,header:#F38BA8,info:#CBA6F7,pointer:#F5E0DC \
            --color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#CBA6F7,hl+:#F38BA8 \
            --color=selected-bg:#45475A \
            --color=border:#6C7086,label:#CDD6F4 \
			--layout=reverse \
			--border=rounded \
			--header-first \
			--padding=2 \
			--margin=2 \
			--info=inline-right"

						
    if [ "$UID" != "0" ]; then
        pid=$(ps -f -u $UID | sed 1d | fzf --header="SELECT PROCESS TO KILL"| awk '{print $2}')
    else
        pid=$(ps -ef | sed 1d | fzf | awk '{print $2}')
    fi

    if [ "x$pid" != "x" ]
    then
        echo $pid | xargs kill -${1:-9}
    fi	
}
alias fk='fkill'
alias fki='fkill'

fshow() {
  git log --graph --color=always \
      --format="%C(auto)%h%d %s %C(black)%C(bold)%cr" "$@" |
  fzf --ansi --no-sort --reverse --tiebreak=index --bind=ctrl-s:toggle-sort \
      --bind "ctrl-m:execute:
                (grep -o '[a-f0-9]\{7\}' | head -1 |
                xargs -I % sh -c 'git show --color=always % | less -R') << 'FZF-EOF'
                {}
FZF-EOF"
}
