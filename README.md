# Devoir DevOps — L3 Génie Logiciel

Application `todo-api` (Java 21, Spring Boot), la même que dans les TP.

- `Dockerfile` : contient volontairement des erreurs. À corriger dans la partie 2.
- `.github/workflows/devoir.yml` : squelette avec 5 TODO. À compléter dans la partie 3.
- `PARAMS.md` : à remplir avec vos paramètres personnels.
- `preuves/` : déposer ici toutes vos captures d'écran (S0-1.png, S1-1.png, …).

Suivre uniquement les consignes du sujet PDF.

## Remise
Tout est remis dans ce dépôt GitHub, et uniquement ici : le code, `compose.yaml`,
le dossier `preuves/` et le sujet PDF rempli `Devoir_DevOps_amcissedk.pdf` à la racine.
Seul ce qui est poussé avant l'heure de fin est pris en compte.

## Captures S3-1, S3-3 et S3-4 au terminal
Avec autorisation, ces trois captures montrent le terminal au lieu du navigateur.
Elles utilisent `gh`, l'outil en ligne de commande de GitHub, qui lit les mêmes informations que le site.

Au début de chaque capture :
- `whoami; hostname; date` : l'utilisateur, la machine et la date.
- `gh api user` : le compte GitHub connecté.

**S3-1, variable et secret**
- `gh repo view` : l'URL du dépôt.
- `gh variable list` : la variable `CODE_SEANCE` et sa valeur.
- `gh secret list` : le secret `EMAIL`, sans jamais afficher sa valeur.

**S3-3, pipeline réussi**
- `gh run view 51158750300` : le run et ses jobs `build-test` et `docker` en vert.
- `gh run view 51158750300 --log` : les journaux du run, filtrés avec `grep` pour garder la ligne « Signature ».

**S3-4, pull request en échec**
- `gh pr view ci/rouge-amcissedk` : le numéro, le titre et le lien de la pull request.
- `gh pr checks ci/rouge-amcissedk` : l'état des checks, avec `build-test` en rouge.
