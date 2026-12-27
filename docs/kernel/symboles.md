# Symboles

Le noyau `GENERIC` fourni par FreeBSD contient généralement une table de
symboles. Vérifier :

```bash
nm -n /boot/kernel/kernel | head
file /boot/kernel/kernel
```

### Symboles utiles à connaître

| Symbole | Rôle |
|---|---|
| `_start` | Point d'entrée |
| `kdb_enter` | Entrée dans le débogueur noyau |
| `syscall` | Table des appels système |
| `vmspace` | Espace mémoire virtuel |
