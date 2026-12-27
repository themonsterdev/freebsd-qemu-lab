# Script setup-vm.sh

## Ce que fait `setup-vm.sh`

1. Crée `images/base/`, `images/work/`, `config/`, `logs/`.
2. Télécharge l'image `.xz` si absente.
3. Décompresse l'image (`xz -d`).
4. Vérifie la présence de `user-data` et `meta-data` dans `config/`.
5. Génère `images/work/seed.iso` avec `mkisofs` (volume `cidata`).
6. Copie l'image de base vers `images/work/freebsd.qcow2`.

!!! note "Cloud-init obligatoire"
    `setup-vm.sh` s'arrête si `user-data` ou `meta-data` sont absents.
    Voir [Configuration](../configuration/cloud-init.md) pour les créer.
