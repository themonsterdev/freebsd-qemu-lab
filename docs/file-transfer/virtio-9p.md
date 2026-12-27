# Partage via virtio-9p

Pour un partage de dossier, ajouter dans `run-qemu.sh` :

```bash
-virtfs local,path=/chemin/partage,mount_tag=hostshare,security_model=none
```

Puis dans la VM :

```bash
mount -t p9fs hostshare /mnt
```
