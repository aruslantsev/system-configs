# Gentoo @ ExpertBook

Hostname: `expertbook`

ASUS ExpertBook laptop: Plasma desktop, TLP, Secure Boot / UKI, module signing wrappers, nftables (SSH, KDE Connect, mDNS).

## Notable paths

| Path | Purpose |
|------|---------|
| `portage/` | `make.conf`, `package.use` |
| `tlp/` | Power management |
| `grub.cfg` / `grub.cfg.secureboot` | Boot + Secure Boot variant |
| `kernel/` | Latest + one previous `config-*`; `make_uki.sh`, `sign/` |
| `plasma/SystemMonitor/` | Custom System Monitor pages (sensors) |
| `nft-ruleset` | Host firewall |

## fstab note: `barrier=0`

ext4 mounts use `barrier=0` (same tradeoff as Homeserver). Revisit if moving to storage without battery/UPS protection.
