# system-configs

Versioned snapshots and templates for personal hosts and shared services.
Not an automated deploy tree — copy or rsync pieces into `/etc` (and related paths) as needed.

Retired trees (`*/old/**`) were pruned from `master`.
Restore from tag **`archive/pre-cleanup-2026-12`** if needed. Kernel configs are kept in full under each host.

## Hosts

| Path | Role |
|------|------|
| [Gentoo/Homeserver](Gentoo/Homeserver/) | Home NAS/server (Samba, NFS, ssh-remote, disks-spindown) |
| [Gentoo/ExpertBook](Gentoo/ExpertBook/) | Laptop (Plasma, TLP, Secure Boot / UKI) |
| [Gentoo/RaspberryPi5](Gentoo/RaspberryPi5/) | Raspberry Pi 5 (aarch64) |
| [Debian/vps](Debian/vps/) | Thin VPS snapshot (limits, sysctl, groups; sshd via symlink) |

## Applications

Shared service templates under [`Applications/`](Applications/):

| Dir | Notes |
|-----|--------|
| `openvpn/` | Server/client templates + EasyRSA helper scripts |
| `zabbix/` | Docker compose + agent2 patches (`.env` is a placeholder template) |
| `rsyslog.d/` | Local dump / send / receive-remote (placeholder DB password) |
| `selinux/` | Custom policy modules |
| `dhcp/` | Sample home LAN `dhcpd.conf` |
| `acpi/`, `vuescan/`, `apache/` | Small one-off configs |

## Scripts

Utility scripts under [`scripts/`](scripts/) (hw, kernel, vm, usr).

SSH ad-hoc helpers: [`scripts/ssh/`](scripts/ssh/) — for boot-time reverse tunnels use **[ssh-remote](https://github.com/aruslantsev/ssh-remote)** instead.

## Related repositories

| Repo | Role |
|------|------|
| [dotfiles](https://github.com/aruslantsev/dotfiles) | User home configs (git, nano, tmux, aliases) |
| [beautiful-shell](https://github.com/aruslantsev/beautiful-shell) | Shell prompt / environment framework |
| [ssh-remote](https://github.com/aruslantsev/ssh-remote) | Reverse SSH tunnel service at boot |
| [disks-spindown](https://github.com/aruslantsev/disks-spindown) | HDD spindown daemon (Homeserver) |

## Applying configs

1. Pick the host directory that matches the machine.
2. Diff against live `/etc` (and Portage files under `/etc/portage`).
3. Copy only the files you intend to change; reboot/restart services as needed.
4. Kernel configs live under `Gentoo/<host>/kernel/` (full history of `config-*` files).
