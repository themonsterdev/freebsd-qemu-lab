# Depuis l'hôte (sans démarrer la VM)

Monter l'image `qcow2` avec `guestfish` :

```bash
guestfish -a images/work/freebsd.qcow2 -i
><fs> ls /boot/kernel
><fs> download /boot/kernel/kernel ./dump/kernel
><fs> download /boot/kernel/kernel.ko ./dump/kernel.ko
><fs> exit
```
