# -*- shell-script -*-

export XDG_CONFIG_HOME="$HOME/.config"
export CONFIG="$HOME/.config"
export CFG="$HOME/.cfg"
export ZSH="$CONFIG/zsh/oh-my-zsh"
export PROMPT='%F{red}[%n.%m]%f %F{magenta}%~%f %F{green}#%f '
export DISPLAY='localhost:0.0'
export PATH=$PATH:/snap/bin

export EDITOR=/usr/bin/nvim
export HISTCONTROL=ignoredups           # ignore les doublons dans l'historique
export HISTCONTROL=ignoreboth           # ignore les entres doubles successives
export WINEDEBUG=-all                   # enleve le debug des applis wine

export GIMP2_DIRECTORY=$CONFIG/gimp
export GEM_PATH=$HOME/code/ruby/gems
export CLICOLOR=1

export OS=$(uname -s | tr "[:upper:]" "[:lower:]")
if [[ ${OS} = linux ]]; then 
	if uname -a |grep "microsoft" 1>/dev/null 2>/dev/null; then
    		OS=windows
	fi
	export $(grep ^ID= /etc/os-release | sed -e s/ID/OSID/ | tr "[:upper:]" "[:lower:]")
fi

export PAGER='less'
#export LESS='-i -N -w -z-4 -g -e -M -X -F -R -P%y?f%f :stdin .?pb%pb\%:?lbLine %lb:?bbByte %bb:-...'
export SHELL=zsh

# Conda python
export CONDARC="$HOME/.config/conda/condarc"
export CONDA_ROOT="$HOME/.conda"

# Ruby world
export RUBYLIB=$HOME/code/ruby:$CONFIG/ruby
export IRBRC=$CONFIG/ruby/irbrc
export GEM_HOME=$HOME/.gems
export PATH="$PATH:$GEM_HOME/bin"

# Docker
#export DOCKER_HOST=192.168.1.1:2375

# Git
#export GIT_CONFIG=$CONFIG/git/gitconfig
export GIT_CONFIG_GLOBAL=$CONFIG/git/gitconfig

# GnuPG
export GNUPGHOME=$CONFIG/gpg

# Aws
export AWS_CONFIG_FILE=$CONFIG/aws/config
export AWS_SHARED_CREDENTIALS_FILE=$CONFIG/aws/credentials

# Vcenter REST topology
export vrest_session="rest/com/vmware/cis/session"
export vrest_list="rest/vcenter/vm"

# Nixos flakes and co
export NH_FLAKE=$HOME/code/nixos

# Claude code
export ANTHROPIC_BASE_URL="http://localhost:11434"
export ANTHROPIC_AUTH_TOKEN="ollama"
export ANTHROPIC_API_KEY=""
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=0
export PATH="$HOME/.local/bin:$PATH"

# Ollama
export OLLAMA_NUM_GPU=24

# EOF
