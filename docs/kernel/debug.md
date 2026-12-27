# Debug

Le port `isa-debugcon` (`0x402`) est exposé côté QEMU. Côté FreeBSD, on peut
y écrire via `outb` depuis un module noyau — utile pour tracer des
événements sans interférer avec la console série.

## Configuration du noyau

```bash
sysctl -a | grep -E 'kern|vm|hw'
```

!!! note "Cadre"
    Les analyses décrites ici portent sur le noyau FreeBSD **standard** exécuté
    dans la VM de laboratoire. Aucun noyau modifié n'est publié.
