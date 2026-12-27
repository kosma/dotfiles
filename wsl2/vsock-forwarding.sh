SSH_AUTH_SOCK="$HOME/.ssh/vsock-agent.socket"
GPG_AUTH_SOCK="$(gpgconf --list-dirs agent-socket)"

start_vsock_relay() {
    local vsock_port="$1"
    local socket_path="$2"

    if ss -xlH 2>/dev/null | grep -Fq -- "$socket_path"; then
        return
    fi

    mkdir -m 700 -p -- "$(dirname "$socket_path")"
    rm -f -- "$socket_path"

    (
        nohup socat \
            "UNIX-LISTEN:${socket_path},fork,mode=0600" \
            "VSOCK-CONNECT:2:${vsock_port}" \
            </dev/null >/dev/null 2>&1 &
    )
}

start_vsock_relay 1145141919 "$SSH_AUTH_SOCK" 
start_vsock_relay 1145141920 "$GPG_AUTH_SOCK" 

export SSH_AUTH_SOCK
