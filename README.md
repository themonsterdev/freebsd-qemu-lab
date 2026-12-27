# freebsd-vm-qemu

Environnement de laboratoire **FreeBSD sous QEMU**, isolé et reproductible.

## Prérequis

- macOS (Apple Silicon ou Intel) ou Linux
- [Homebrew](https://brew.sh/) (macOS)
- `qemu` (`qemu-system-x86_64`)
- `cdrtools` (fournit `mkisofs`)
- `xz`
- `python3` + `mkdocs` + `mkdocs-material` (pour la documentation)

## Installation des dépendances

```bash
brew install qemu cdrtools xz
```

```bash
python3 -m pip install mkdocs mkdocs-material --break-system-packages
```

## Démarrage rapide

```bash
# 1. Préparer l'image FreeBSD et le seed cloud-init
bash scripts/setup-vm.sh

# 2. Lancer la VM
bash scripts/run-qemu.sh

# 3. Réinitialiser la VM (retour à l'image de base)
bash scripts/reset-vm.sh
```

## Documentation

La documentation complète est dans `docs/` et utilise **MkDocs Material**.

```bash
# Servir la documentation en local
python3 -m mkdocs serve

# Deployer
mkdocs gh-deploy --force
```

Puis ouvrir `http://127.0.0.1:8000`.

## Structure du dépôt

```text
freebsd-vm-qemu/
├── scripts/
│   ├── setup-vm.sh    # prépare l'image et le seed cloud-init
│   ├── run-qemu.sh    # lance la VM
│   └── reset-vm.sh    # réinitialise la VM
├── docs/              # documentation MkDocs Material
├── images/
│   ├── base/          # image qcow2 téléchargée (non versionnée)
│   └── work/          # copie de travail + seed.iso (non versionnée)
└── logs/              # journaux série (non versionnés)
```

## Périmètre

Cette documentation décrit uniquement la mise en place et l'utilisation d'un
environnement de laboratoire. Aucun code d'exploit ni contournement de
protection n'y est publié.

## Licence

MIT — voir [LICENSE](LICENSE).
