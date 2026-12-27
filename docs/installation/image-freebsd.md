# Image FreeBSD

Le script `scripts/setup-vm.sh` télécharge automatiquement l'image
`FreeBSD-14.4-RELEASE-amd64-BASIC-CLOUDINIT-ufs.qcow2.xz` depuis
`download.freebsd.org`, avec repli sur `ftp-archive.freebsd.org`.

```bash
bash scripts/setup-vm.sh
```

## Options

Le script accepte en argument :

- une **URL** directe (`https://...`) vers une image `.qcow2` ou `.qcow2.xz` ;
- un **chemin local** vers une image `.qcow2` ou `.qcow2.xz` ;
- rien : utilisation de l'image par défaut.

```bash
# URL personnalisée
bash scripts/setup-vm.sh https://example.org/FreeBSD-14.4-RELEASE-amd64-BASIC-CLOUDINIT-ufs.qcow2.xz

# Fichier local
bash scripts/setup-vm.sh ~/Downloads/FreeBSD-14.4-RELEASE-amd64-BASIC-CLOUDINIT-ufs.qcow2.xz
```
