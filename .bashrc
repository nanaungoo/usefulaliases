export SSH_AUTH_SOCK=$PREFIX/var/run/ssh-agent.socket
[ -f ~/.bash_aliases ] && . ~/.bash_aliases
aliasdoc() {
  awk '
  /^# ----------/ {
    print "\n" $0
    next
  }

  /^alias / {
    line=$0

    # extract name
    name=line
    sub(/^alias /,"",name)
    sub(/=.*/,"",name)

    # extract command (inside quotes)
    cmd=line
    sub(/^[^=]*='\''/,"",cmd)
    sub(/'\''.*/,"",cmd)

    # extract description
    desc=""
    if (line ~ /#/) {
      desc=line
      sub(/.*#/,"",desc)
    }

    printf "alias %-6s → %-30s | %s\n", name, cmd, desc
  }' ~/.bash_aliases
}

alias ah='aliasdoc'

# SSH Agent Automation
export SSH_AUTH_SOCK="$HOME/.ssh/agent/ssh-auth-sock"
if [ ! -S "$SSH_AUTH_SOCK" ]; then
    mkdir -p ~/.ssh/agent
    eval $(ssh-agent -s -a "$SSH_AUTH_SOCK") > /dev/null
fi

# Automatically add your key if not already loaded
if ! ssh-add -l > /dev/null 2>&1; then
    ssh-add ~/.ssh/id_ed25519 2>/dev/null
fi
