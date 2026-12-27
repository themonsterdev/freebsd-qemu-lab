# Bonnes pratiques

- **Snapshots** avant toute modification du userland :

  ```bash
  qemu-img snapshot -c clean images/work/freebsd.qcow2
  ```

- **Isolation** : le NAT utilisateur n'expose pas la VM sur le réseau local.
- **Reproductibilité** : versionner les scripts, pas les images.
