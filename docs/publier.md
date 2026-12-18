---
title: Publier
---

# Publier

## Avant de publier

Vérifie ces quelques points :

- `preview.png` à la racine : vignette de la page Steam Workshop (idéalement
  512x512).
- `poster.png` dans `42/` : image affichée dans la liste des mods du jeu.
- `mod.info` : `id`, `name`, `modversion` et `versionMin` sont à jour.
- `workshop.txt` : `title`, `description`, `tags` et `visibility` sont corrects.
- Le mod a été testé en jeu et `console.txt` ne remonte pas d'erreur Lua.

## `workshop.txt`

Rappel des champs (voir [Structure du mod](structure-du-mod.html) pour le détail) :

```text
version=1
title=ExampleMod
description=Un mod d'exemple commenté pour Project Zomboid (Build 42).
description=
description=Faites un clic droit sur un marteau dans votre inventaire.
tags=Build 42
visibility=public
```

La description accepte le BBCode (gras, listes, titres, etc.). Une ligne
`description=` crée un paragraphe.

## Première publication

1. Dans le jeu, utilise le bouton de publication Workshop : il lit le dossier de
   travail `%USERPROFILE%\Zomboid\Workshop\ExampleMod`.
2. Au premier envoi, Steam crée l'élément Workshop et ajoute une ligne `id=` dans
   `workshop.txt`.
3. **Ne supprime pas cette ligne `id=`** : sans elle, l'envoi suivant créerait un
   nouvel élément au lieu de mettre à jour le tien.

Pour tester tranquillement, commence avec `visibility=unlisted`, puis passe à
`public` quand tout est prêt.

## Mettre à jour le mod

1. Augmente `modversion` dans `mod.info` (par exemple `42-1.0.1`).
2. Mets à jour la description dans `workshop.txt` si nécessaire.
3. Republie depuis le jeu.

Le `id=` déjà présent dans `workshop.txt` garantit que la mise à jour remplace la
version précédente.

## Bonnes pratiques

- Garde le même `id` de mod dans `mod.info` : c'est lui qui relie les sauvegardes
  et les dépendances entre mods.
- Utilise un dossier de travail par élément Workshop, avec son propre
  `workshop.txt` : publier le mauvais dossier enverrait le mod sur le mauvais
  élément.
- Documente les changements importants dans la description ou dans un fichier
  prévu à cet effet.

## Et le site de documentation ?

Le dossier `docs/` contient ce site (GitHub Pages) et n'est pas nécessaire au
fonctionnement du mod. Pour l'activer sur GitHub :

1. Ouvre les paramètres du dépôt : **Settings → Pages**.
2. Choisis **Deploy from a branch**.
3. Sélectionne la branche `main` et le dossier `/docs`, puis enregistre.

Le site sera publié à l'adresse `https://<utilisateur>.github.io/<depot>/`.

## La suite

- [Glossaire](glossaire.html)
