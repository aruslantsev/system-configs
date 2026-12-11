#!/usr/bin/env bash
# Ad-hoc local port-forward loop. Prefer ssh-remote for boot-time reverse tunnels:
#   https://github.com/aruslantsev/ssh-remote

set -euo pipefail

INSECURE=0
ARGS=()
for arg in "$@"; do
	case "$arg" in
		--insecure) INSECURE=1 ;;
		-h|--help)
			echo "Usage: $0 [--insecure] HOST PORT_REMOTE PORT_LOCAL IDENTITY"
			echo "  Local forward: -L PORT_LOCAL:localhost:PORT_REMOTE"
			exit 0
			;;
		*) ARGS+=("$arg") ;;
	esac
done

HOST="${ARGS[0]:-}"
PORT_REMOTE="${ARGS[1]:-}"
PORT_LOCAL="${ARGS[2]:-}"
IDENTITY="${ARGS[3]:-}"
INTERVAL=10

if [ -z "$HOST" ] || [ -z "$PORT_REMOTE" ] || [ -z "$PORT_LOCAL" ] || [ -z "$IDENTITY" ]; then
	echo "Usage: $0 [--insecure] HOST PORT_REMOTE PORT_LOCAL IDENTITY" >&2
	exit 1
fi

HOST_KEY_OPTS=()
if [ "$INSECURE" -eq 1 ]; then
	HOST_KEY_OPTS=(-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null)
	echo "WARNING: host key verification disabled (--insecure)" >&2
fi

if [ -z "${SSH_AGENT_PID:-}" ]; then
	KILL_AGENT=1
else
	KILL_AGENT=0
fi

if [ "$KILL_AGENT" -eq 1 ]; then
	trap 'echo "Caught signal"; echo "Killing ssh-agent"; ssh-agent -k; exit' INT TERM
else
	trap 'exit' INT TERM
fi

if [ "$KILL_AGENT" -eq 1 ]; then
	echo "Starting ssh-agent"
	eval "$(ssh-agent)"
	ssh-add "${IDENTITY}"
fi

while true; do
	ssh \
		-o TCPKeepAlive=no \
		-o ExitOnForwardFailure=yes \
		-o ConnectTimeout=15 \
		-o ServerAliveInterval=30 \
		-o ServerAliveCountMax=3 \
		"${HOST_KEY_OPTS[@]}" \
		-N -L "${PORT_LOCAL}:localhost:${PORT_REMOTE}" -i "${IDENTITY}" "${HOST}" || true
	echo Restarting...
	sleep "$INTERVAL"
done
