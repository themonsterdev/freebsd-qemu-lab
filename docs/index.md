# FreeBSD on QEMU

Notes de recherche sur un environnement **FreeBSD virtualisé sous QEMU**, utilisé
comme banc d'essai isolé pour l'analyse système et le reverse engineering.

!!! info "Périmètre"
    Cette documentation décrit uniquement la mise en place et l'utilisation d'un
    environnement de laboratoire. Aucun code d'exploit ni contournement de
    protection n'y est publié.

## Vue d'ensemble

| Élément | Valeur |
|---|---|
| Architecture | `amd64` |
| CPU émulé | `EPYC` (QEMU) |
| vCPU | `16` |
| RAM | `2 Go` |
| Système | `FreeBSD 14.4-RELEASE` |
| Image de base | `FreeBSD-14.4-RELEASE-amd64-BASIC-CLOUDINIT-ufs.qcow2` |
| Réseau | NAT utilisateur, `hostfwd` SSH sur `2225` |

## Arborescence du projet

```text
ps5-freebsd-qemu/
├── images/
│   ├── base/          # image qcow2 téléchargée (non versionnée)
│   └── work/          # copie de travail + seed.iso (non versionnée)
├── logs/              # journaux série (non versionnés)
├── scripts/
│   ├── setup-vm.sh    # prépare l'image et le seed cloud-init
│   └── run-qemu.sh    # lance la VM
└── docs/              # cette documentation
```

## Démarrage rapide

```bash
# 1. Préparer l'environnement (téléchargement + seed.iso)
bash scripts/setup-vm.sh

# 2. Lancer la VM
bash scripts/run-qemu.sh
```

## Pages

- [Installation](installation/index.md) — prérequis et préparation
- [Configuration](configuration/index.md) — cloud-init et réseau
- [File Transfer](file-transfer/index.md) — copier des fichiers dans la VM
- [Dump Kernel](dump-kernel/index.md) — récupérer le noyau de la VM
- [Kernel](kernel/index.md) — notes sur le noyau
- [Userland](userland/index.md) — notes sur l'espace utilisateur
