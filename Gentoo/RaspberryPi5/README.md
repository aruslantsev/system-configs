# Gentoo @ Raspberry Pi 5

Hostname: `raspberrypi`

aarch64 Gentoo on Raspberry Pi 5. Boot firmware under `boot/` (`cmdline.txt`, `config.txt`), LVM root, udev rules.

No in-repo kernel config tree / grub / nftables snapshot — firmware + userspace/OpenRC focused.

## Notable paths

| Path | Purpose |
|------|---------|
| `boot/` | Pi firmware / cmdline |
| `portage/` | aarch64 `make.conf`, USE, accept_keywords |
| `udev/` | Device rules |
| `sudoers` | Includes NOPASSWD helpers for power commands |
