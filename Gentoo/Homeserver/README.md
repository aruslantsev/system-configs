# Gentoo @ Homeserver

Hostname: `homeserver`

Home server / NAS profile: bonded networking, mdadm, Samba, NFS exports, nftables, rsyslog, UKI build helpers.

## Packaged services (external repos)

Enabled in `world` / runlevels:

- **[ssh-remote](https://github.com/aruslantsev/ssh-remote)** — `ssh-remote.do-gw0`, `ssh-remote.ruvds-gw0`
- **[disks-spindown](https://github.com/aruslantsev/disks-spindown)** — spindown idle HDDs

## Notable paths

| Path | Purpose |
|------|---------|
| `portage/` | `make.conf`, `package.use` |
| `nft-ruleset` | Drop-policy firewall (SSH, NFS, Samba, mDNS, …) |
| `samba/`, `exports` | File sharing |
| `kernel/` | Latest + one previous `config-*`; `make_uki.sh` |
| `fstab` | LVM volumes |

## fstab note: `barrier=0`

Root/home/distfiles use `barrier=0` on ext4 (throughput tradeoff vs crash integrity). Intentional for this host’s disks/UPS setup; do not copy blindly to laptops without reviewing risk.
