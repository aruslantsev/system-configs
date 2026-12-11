#!/usr/bin/env bash
# Ad-hoc reverse tunnel loop. Prefer ssh-remote for boot-time tunnels:
#   https://github.com/aruslantsev/ssh-remote

set -euo pipefail

INSECURE=0
ARGS=()
for arg in "$@"; do
	case "$arg" in
		--insecure) INSECURE=1 ;;
		-h|--help)
			echo "Usage: $0 [--insecure] USER HOST PORT IDENTITY"
			echo "  Remote forward: -R PORT:localhost:22"
			exit 0
			;;
		*) ARGS+=("$arg") ;;
	esac
done

USER="${ARGS[0]:-}"
HOST="${ARGS[1]:-}"
PORT="${ARGS[2]:-}"
IDENTITY="${ARGS[3]:-}"
INTERVAL=10

if [ -z "$USER" ] || [ -z "$HOST" ] || [ -z "$PORT" ] || [ -z "$IDENTITY" ]; then
	echo "Usage: $0 [--insecure] USER HOST PORT IDENTITY" >&2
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
		-N -R "${PORT}:localhost:22" -i "${IDENTITY}" "${USER}@${HOST}" || true
	echo Restarting...
	sleep "$INTERVAL"
done
