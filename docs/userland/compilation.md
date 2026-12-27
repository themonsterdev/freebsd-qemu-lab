# Compilation depuis les sources

```bash
# Récupérer l'arbre des sources
git clone --depth 1 --branch releng/14.4 https://git.FreeBSD.org/src.git /usr/src

# Compiler le monde
cd /usr/src
make -j$(sysctl -n hw.ncpu) buildworld
```
