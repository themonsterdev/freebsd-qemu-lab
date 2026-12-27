# Dépendances

### Installation des dépendances

=== "macOS"

    ```bash
    brew install qemu cdrtools xz
    ```

=== "Linux (Debian/Ubuntu)"

    ```bash
    sudo apt install qemu-system-x86 qemu-utils genisoimage xz-utils
    ```

### Vérification

```bash
qemu-system-x86_64 --version
mkisofs --version
xz --version
```

!!! warning "brew install mkisofs ne fonctionne pas"
    `mkisofs` n'est pas une formule Homebrew. Il est fourni par `cdrtools`.
    Utilise `brew install cdrtools`.
