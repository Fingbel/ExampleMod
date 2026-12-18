---
title: Structure du mod
---

# Structure du mod

## Arborescence de FingExampleMod

```text
FingExampleMod/                          <- copie de travail locale
  preview.png                        <- vignette Steam Workshop
  workshop.txt                       <- fiche de publication Workshop
  README.md                          <- présentation rapide du projet
  docs/                              <- documentation (hors du mod)
  Contents/
    mods/
      FingExampleMod/
        42/
          mod.info
          poster.png
          media/
            sandbox-options.txt
            ui/fingexamplemod_icon.png
            lua/
              shared/FingExampleMod_Shared.lua
              shared/Translate/EN/ContextMenu.json
              shared/Translate/EN/Sandbox.json
              shared/Translate/FR/ContextMenu.json
              shared/Translate/FR/Sandbox.json
              client/FingExampleMod_Client.lua
              client/TimedActions/ISFingExampleModAction.lua
              server/FingExampleMod_Server.lua
```

Seul le dossier `Contents/mods/FingExampleMod/42/` constitue le mod. Le reste
(`workshop.txt`, `preview.png`, `README.md`, `docs/`) sert à la publication ou au
développement.

## `mod.info`

Le fichier `mod.info` se trouve dans `Contents/mods/<DossierMod>/42/`.

| Champ | Rôle |
|---|---|
| `name` | Nom affiché dans la liste des mods. |
| `id` | Identifiant unique, sans espaces. À garder stable dans le temps. |
| `description` | Description affichée avec le mod. |
| `poster` | Image de la liste des mods, relative au dossier du mod (`42/`). |
| `modversion` | Version du mod, par convention `<build>-<semver>` (ex. `42-1.0.0`). |
| `versionMin` | Version minimale du jeu (ex. `42.0.0`). |
| `url` | Page ou code source du mod (facultatif). |

```text
name=FingExampleMod
id=FingExampleMod
description=Un mod d'exemple commenté pour Project Zomboid (Build 42).
poster=poster.png
modversion=42-1.0.0
versionMin=42.0.0
url=
```

## `workshop.txt`

Le fichier `workshop.txt` se trouve à la racine du dossier de travail, à côté de
`Contents/`.

| Champ | Rôle |
|---|---|
| `version` | Version du format de `workshop.txt` (laisser `1`). |
| `title` | Titre de la page Steam Workshop. |
| `description` | Description de la page. Une ligne `description=` par paragraphe. |
| `tags` | Tags séparés par des points-virgules (ex. `Build 42;Multiplayer`). |
| `visibility` | `public`, `unlisted` ou `friendsOnly` selon les cas. |
| `id` | ID Steam de l'élément Workshop, ajouté après la première publication. |

```text
version=1
title=FingExampleMod
description=Un mod d'exemple commenté pour Project Zomboid (Build 42).
description=
description=Faites un clic droit sur un marteau dans votre inventaire.
tags=Build 42
visibility=public
```

Voir [Publier](publier.html) pour le cycle de publication.

## Le dossier `media/`

| Chemin | Contenu |
|---|---|
| `lua/shared/` | Lua chargé côté client ET serveur, en premier. |
| `lua/client/` | Lua chargé uniquement côté joueur (interface, menus, actions). |
| `lua/server/` | Lua chargé uniquement côté serveur / hôte solo. |
| `lua/client/TimedActions/` | Actions temporisées (barre de progression). |
| `lua/shared/Translate/<LANGUE>/` | Traductions (`EN`, `FR`, etc.). |
| `ui/` | Images d'interface (icônes de menus, etc.). |
| `scripts/` | Scripts d'objets, recettes, etc. (fichiers `.txt`). |
| `sandbox-options.txt` | Déclaration des options Sandbox. |

Tout fichier `.lua` placé sous `lua/` est chargé automatiquement ; il n'y a pas de
liste à tenir. Voir [Portées Lua](portees-lua.html) pour savoir où placer ton code.

## Images

- `preview.png` : vignette affichée sur la page Steam Workshop, idéalement 512x512.
- `poster.png` : image affichée dans la liste des mods du jeu, 512x512.

Les deux sont des fichiers PNG à remplacer par les tiens.

## Build 41 ou Build 42 ?

| | Build 41 | Build 42 |
|---|---|---|
| Dossier du mod | `Contents/mods/MonMod/` | `Contents/mods/MonMod/42/` |
| `mod.info` | à la racine du mod | dans `42/` |
| `media/` | à la racine du mod | dans `42/` |

Dans les mods Build 42, on rencontre parfois aussi un dossier `common/` à côté de
`42/`, destiné aux fichiers communs à plusieurs versions du jeu. FingExampleMod n'en a
pas besoin et n'utilise que `42/`.

## La suite

- [Portées Lua](portees-lua.html)
- [Traductions](traductions.html)
- [Options Sandbox](options-sandbox.html)
