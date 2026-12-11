# Zabbix agent2

Allow `10050/tcp` for the agent (and rely on host firewall / nftables).

PSK can be created with:

```bash
openssl rand -hex 32 > zabbix_agentd.psk
```

Keep `*.psk` out of git (see repo root `.gitignore`).

## `Server=0.0.0.0/0`

[`zabbix_agent2.conf.patch`](zabbix_agent2.conf.patch) sets `Server=0.0.0.0/0` so any address may initiate active/passive checks at the agent config layer.

**Do not use without network isolation:** restrict with nftables/ufw to the Zabbix server CIDR, and prefer TLS/PSK ([`zabbix_agent2.tls.patch`](zabbix_agent2.tls.patch)). Prefer tightening `Server=` to the real server address when the topology is fixed.
