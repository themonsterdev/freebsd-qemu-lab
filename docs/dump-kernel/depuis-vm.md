# Depuis la VM (recommandé)

## Identifier le noyau actif

```bash
uname -a
sysctl kern.version
ls -l /boot/kernel/kernel
```

## Copier le noyau vers l'hôte

```bash
scp -P 2225 freebsd@localhost:/boot/kernel/kernel ./dump/kernel
```

## Copier les modules

```bash
scp -P 2225 -r freebsd@localhost:/boot/kernel ./dump/kernel-modules
```

## Copier la configuration

```bash
scp -P 2225 freebsd@localhost:/boot/loader.conf ./dump/
scp -P 2225 freebsd@localhost:/etc/rc.conf ./dump/
```
