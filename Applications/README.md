# Applications

Cross-host service templates. Paths and passwords in examples (Zabbix `.env`, rsyslog `pwd=`) are **placeholders** — replace on the real host; do not commit production secrets (keys/PSKs are gitignored at repo root).

| Directory | Purpose |
|-----------|---------|
| `openvpn/` | EasyRSA scripts + `configs/client.conf` / `server.conf` templates |
| `zabbix/` | Docker Compose stack + agent2 patches |
| `rsyslog.d/` | Local logging dump; send/receive remote |
| `selinux/` | Custom `.te` modules + build helper |
| `dhcp/` | Sample `dhcpd.conf` for home LAN |
| `acpi/events/` | ACPI button logging filter |
| `vuescan/` | Scanner udev rules |
| `apache/` | Minimal docker httpd one-liner |
