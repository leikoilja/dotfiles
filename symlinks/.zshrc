# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH
export PATH=$PATH:/opt/homebrew/bin/
export PATH="/Applications/Postgres.app/Contents/Versions/latest/bin:$PATH"

# mise itself lives here; must be on PATH before mise activate runs below
export PATH="/Users/leikoilja/.local/bin:$PATH"

# mise must activate before anything below calls a mise-managed tool
eval "$(mise activate zsh)"

zstyle ':completion:*' menu select
fpath=(~/.zfunc $fpath)

# Locale
export LC_CTYPE=en_US.UTF-8
export LC_ALL=en_US.UTF-8

FPATH="$(brew --prefix)/share/zsh/site-functions:${FPATH}"

autoload -Uz compinit && compinit
autoload -Uz bashcompinit && bashcompinit

# My Customisations...
# ~~~~~~~~~~~~~~~~~~~~

### Environmental variables
export WORKON_HOME=~/Development/Envs


### Tools

# autoenv (https://github.com/kennethreitz/autoenv).
[[ -s "$HOME/.autoenv/activate.sh" ]] && source "$HOME/.autoenv/activate.sh"

# aliases
[[ -f ~/.aliases ]] && source ~/.aliases

# alias python='python3'

# Load tmuxinator completion
source ~/.tmuxinator.zsh

# Preferred editor
# https://github.com/kdheepak/lazygit.nvim
if [ -n "$NVIM_LISTEN_ADDRESS" ]; then
    alias nvim=nvr -cc split --remote-wait +'set bufhidden=wipe'
    export VISUAL="nvr -cc split --remote-wait +'set bufhidden=wipe'"
    export EDITOR="nvr -cc split --remote-wait +'set bufhidden=wipe'"
else
  export EDITOR="$(which nvim)"
  export VISUAL="$(which nvim)"
fi

# https://github.com/jesseduffield/lazygit?tab=readme-ov-file#changing-directory-on-exit
lg()
{
    export LAZYGIT_NEW_DIR_FILE=~/.lazygit/newdir

    lazygit "$@"

    if [ -f $LAZYGIT_NEW_DIR_FILE ]; then
            cd "$(cat $LAZYGIT_NEW_DIR_FILE)"
            rm -f $LAZYGIT_NEW_DIR_FILE > /dev/null
    fi
}

function jmm()
{
  if [ -z "$1" ]
  then
    echo "You must specify the app to make migrations for"
    echo "Example: jmm metis"
  else
    cdjbl
    echo -e "Makemigrations for $1"
    docker compose exec web python manage.py makemigrations "$1"
    echo "Run migration for $1?"
    select yn in "Yes" "No"; do
      case $yn in
        Yes ) docker compose exec web python manage.py migrate "$1"; break;;
        No ) echo "Quiting";;
      esac
    done
  fi
}

function jdm()
{
  if [ -z "$1" ]
  then
    echo "You must specify the app to make datamigration for"
    echo "Example: jdm metis data_migration_name"
  else
    cdjbl
    echo -e "Creating datamigration for $1 with name $2"
    docker compose exec web python manage.py datamigration "$1" "$2"
  fi
}

function gmm()
{
  if [ -z "$1" ]
  then
    echo "You must specify the app to makemigrations for"
    echo "Example: gmm gl"
  else
    gingernest
    echo -e "Makemigrations for $1"
    docker compose exec web poetry run python manage.py makemigrations "$1"
    echo "Run migration for $1?"
    select yn in "Yes" "No"; do
      case $yn in
        Yes ) docker compose exec web poetry run python manage.py migrate "$1"; break;;
        No ) echo "Quiting";;
      esac
    done
  fi
}

# Powerline
# powerline-daemon -q
# POWERLINE_BASH_CONTINUATION=1
# POWERLINE_BASH_SELECT=1
# source /Library/Python/3.8/site-packages/powerline/bindings/bash/powerline.sh

# Sintax highlighter
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

fpath+=${ZDOTDIR:-~}/.zsh_functions
export PATH="/usr/local/opt/openssl@3/bin:$PATH"

# Virtual env
if [[ -n $VIRTUAL_ENV && -e "${VIRTUAL_ENV}/bin/activate" ]]; then
  source "${VIRTUAL_ENV}/bin/activate"
fi

# export PATH="$HOME/.poetry/bin:$PATH"

export NVM_DIR=~/.nvm
nvm() {
  unset -f nvm node npm npx
  [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
  nvm "$@"
}
export PATH="/opt/homebrew/opt/libpq/bin:$PATH"

export LIBMEMCACHED="/opt/homebrew/Cellar/libmemcached/1.0.18_2"

# source shell_secrets file
source ~/.secrets/shell_secrets.sh

export LIBRARY_PATH=$LIBRARY_PATH:/opt/homebrew/opt/openssl/lib

# for superfile
export RUNEWIDTH_EASTASIAN=0
export TENV_AUTO_INSTALL=true


# # oh-my-posh prompt
# if [ "$TERM_PROGRAM" != "Apple_Terminal" ]; then
#   eval "$(oh-my-posh init zsh --config ~/.config/ohmyposh.json)"
# fi

eval "$(starship init zsh)"
# eval "$(op completion zsh)"; compdef _op op

# carapace
eval "$(carapace _carapace)"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# go build executables
export PATH="$PATH:$(go env GOPATH)/bin"

# yazi
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# https://github.com/jobylon/jbl-web
export LDFLAGS="-L$(brew --prefix libmemcached)/lib/"
export CPPFLAGS="-I$(brew --prefix libmemcached)/include/"

# Atuin
eval "$(atuin init zsh)"
function zvm_after_init() {
  # fzf keybindings
  [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

  # atuin search
  zvm_bindkey viins '^R' atuin-search
  zvm_bindkey vicmd '^R' atuin-search
}

# FZF search
export FZF_DEFAULT_OPTS="--extended"

# Telos file
export TELOS_FILE_PATH='/Users/leikoilja/Documents/Obsidian/IL/Quartz/content/2. areas/productivity/telos/telos.md'
export OBSIDIAN_DAILIES_PATH='/Users/leikoilja/Documents/Obsidian/IL/dailies'


eval "$(zoxide init zsh)"

# Instead of eval on every run
# eval "$(opencode completion)"
# do this instead
# opencode completion > ~/.zfunc/_opencode
# to generate once and use func

# export OPENCODE_CONFIG=~/Development/dotfiles/symlinks/opencode.jsonc
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi
# BEGIN_AWS_SSO_CLI

__aws_sso_profile_complete() {
     local _args=${AWS_SSO_HELPER_ARGS:- -L error}
    _multi_parts : "($(/opt/homebrew/bin/aws-sso ${=_args} list --csv Profile))"
}

aws-sso-profile() {
    local _args=${AWS_SSO_HELPER_ARGS:- -L error}
    local _sso=""
    local _profile=""

    if [ -n "$AWS_PROFILE" ]; then
        echo "Unable to assume a role while AWS_PROFILE is set"
        return 1
    fi

    # Parse arguments
    while [ $# -gt 0 ]; do
        case "$1" in
            -S|--sso)
                shift
                if [ -z "$1" ]; then
                    echo "Error: -S/--sso requires an argument"
                    return 1
                fi
                _sso="$1"
                shift
                ;;
            -*)
                echo "Unknown option: $1"
                echo "Usage: aws-sso-profile [-S|--sso <sso-instance>] <profile>"
                return 1
                ;;
            *)
                if [ -z "$_profile" ]; then
                    _profile="$1"
                else
                    echo "Error: Multiple profiles specified"
                    return 1
                fi
                shift
                ;;
        esac
    done

    if [ -z "$_profile" ]; then
        echo "Usage: aws-sso-profile [-S|--sso <sso-instance>] <profile>"
        return 1
    fi

    # Build and execute the eval command with optional SSO flag
    if [ -n "$_sso" ]; then
        eval $(/opt/homebrew/bin/aws-sso ${=_args} -S "$_sso" eval -p "$_profile")
    else
        eval $(/opt/homebrew/bin/aws-sso ${=_args} eval -p "$_profile")
    fi

    if [ "$AWS_SSO_PROFILE" != "$_profile" ]; then
        return 1
    fi
}

aws-sso-clear() {
    local _args=${AWS_SSO_HELPER_ARGS:- -L error}
    if [ -z "$AWS_SSO_PROFILE" ]; then
        echo "AWS_SSO_PROFILE is not set"
        return 1
    fi
    eval $(/opt/homebrew/bin/aws-sso ${=_args} eval -c)
}

compdef __aws_sso_profile_complete aws-sso-profile
complete -C /opt/homebrew/bin/aws-sso aws-sso

# END_AWS_SSO_CLI