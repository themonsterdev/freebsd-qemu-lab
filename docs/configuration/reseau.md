# Réseau

Le script `run-qemu.sh` utilise un réseau **NAT utilisateur** :

```bash
-netdev user,id=net0,hostfwd=tcp::2225-:22
-device virtio-net-pci,netdev=net0
```

- La VM n'est **pas exposée** sur le réseau de l'hôte (NAT).
- Le port SSH de la VM (22) est redirigé vers `localhost:2225` sur l'hôte.

## Connexion SSH

```bash
ssh -p 2225 freebsd@localhost
```
