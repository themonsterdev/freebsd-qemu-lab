# Bonnes pratiques

- **Toujours** dumper depuis une VM arrêtée ou en lecture seule.
- Conserver le hash SHA-256 pour vérifier l'intégrité :

  ```bash
  sha256sum ./dump/kernel > ./dump/kernel.sha256
  ```

- Ne pas publier le noyau extrait (droits d'auteur FreeBSD).
