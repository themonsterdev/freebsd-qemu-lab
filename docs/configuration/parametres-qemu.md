# Paramètres QEMU

| Option | Valeur | Rôle |
|---|---|---|
| `-cpu` | `EPYC` | Modèle CPU émulé |
| `-m` | `2G` | RAM |
| `-smp` | `16` | vCPU |
| `-drive` | `freebsd.qcow2,if=virtio` | Disque système |
| `-netdev` | `user,hostfwd=tcp::2225-:22` | NAT + redirection SSH |
| `-nographic` | — | Console série uniquement |
| `-no-reboot` | — | Ne pas redémarrer après arrêt |
| `-cdrom` | `seed.iso` | Volume cloud-init |
| `-chardev` | `file,path=logs/serial.log` | Journal série |
| `-device` | `isa-debugcon,iobase=0x402` | Port de debug |
