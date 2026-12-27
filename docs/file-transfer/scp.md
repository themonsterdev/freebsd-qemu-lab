# SCP via SSH (recommandé)

Le port 22 de la VM est redirigé vers `localhost:2225` :

```bash
# Hôte → VM
scp -P 2225 ./fichier freebsd@localhost:/home/freebsd/

# VM → Hôte
scp -P 2225 freebsd@localhost:/home/freebsd/fichier ./fichier
```
