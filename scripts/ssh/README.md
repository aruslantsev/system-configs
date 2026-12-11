# SSH helper scripts (manual / debug)

For a **reverse tunnel started at boot** (machine without a public IP), use the packaged service instead:

- **[ssh-remote](https://github.com/aruslantsev/ssh-remote)** — OpenRC/systemd unit; Homeserver enables it via runlevels / `world`.

Scripts here are for ad-hoc sessions only.

| Script | Purpose |
|--------|---------|
| `ssh_reverse.sh` | Looping remote forward (`-R`) |
| `ssh_portforward.sh` | Looping local forward (`-L`) |
| `ssh-tunnel.py` + `ssh-tunnel.json.example` | Multi-host local/remote forwards from JSON |

Copy `ssh-tunnel.json.example` → `ssh-tunnel.local.json` (gitignored) for real hosts.

By default these scripts **verify host keys**. Pass `--insecure` only when you knowingly skip verification (`StrictHostKeyChecking=no`).
