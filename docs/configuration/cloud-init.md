# Cloud-init

La VM utilise **cloud-init** via un volume ISO (`seed.iso`, volume `cidata`).
Deux fichiers sont nécessaires dans `config/` :

- `user-data`
- `meta-data`

## `meta-data`

```yaml
instance-id: freebsd-lab-01
local-hostname: freebsd-lab
```

## `user-data`

Exemple minimal : création d'un utilisateur.

```yaml
#cloud-config
chpasswd:
  list: |
    root:freebsd
  expire: False
ssh_pwauth: True
runcmd:
  - echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config
  - service sshd restart
```

!!! tip "Générer une clé dédiée"
    ```bash
    ssh-keygen -t ed25519 -f ~/.ssh/freebsd_lab -C "freebsd-lab"
    ```
