# seed.iso

Le script `setup-vm.sh` génère l'ISO automatiquement :

```bash
mkisofs -output "$WORK_DIR/seed.iso" -volid cidata -joliet -rock \
  "$CLOUD_DIR/user-data" "$CLOUD_DIR/meta-data"
```

## Vérifier le contenu de l'ISO

```bash
hdiutil attach images/work/seed.iso   # macOS
ls /Volumes/cidata/
hdiutil detach /Volumes/cidata
```
