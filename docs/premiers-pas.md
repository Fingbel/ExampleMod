---
title: Premiers pas
---

# Premiers pas

## Qu'est-ce qu'un mod ?

Un mod est un dossier que Project Zomboid charge en plus du jeu de base. Il peut
contenir du code Lua (pour réagir aux événements et ajouter des actions), des
ressources (images, sons, scripts d'objets) et des traductions.

Le jeu ne modifie jamais ses propres fichiers : il superpose le contenu des mods
activés à celui du jeu.

## Où le jeu cherche-t-il les mods ?

Pendant le développement, tu travailles directement dans :

`%USERPROFILE%\Zomboid\Workshop\<NomDuMod>`

Le jeu lit ce dossier localement : pas besoin de copier le mod ailleurs. Les
joueurs, eux, récupèrent le mod via le Steam Workshop une fois publié.

## Arborescence minimale (Build 42)

Pour le Build 42, le jeu cherche le contenu du mod dans un sous-dossier de version
`42/` :

```text
MonMod/                       <- dossier de travail (%USERPROFILE%\Zomboid\Workshop\MonMod)
  workshop.txt                <- fiche de publication Workshop (voir Publier)
  preview.png                 <- vignette Steam Workshop
  Contents/
    mods/
      MonMod/                 <- le mod
        42/                   <- fichiers Build 42
          mod.info            <- identité du mod
          poster.png          <- image dans la liste des mods
          media/
            lua/
              client/
                MonMod_Client.lua
```

Le dossier `Contents/mods/MonMod/42/` est le seul nécessaire pour que le jeu
reconnaisse le mod. `workshop.txt` et `preview.png`, à la racine, servent à la
publication.

## Un `mod.info` minimal

```text
name=MonMod
id=MonMod
description=Mon premier mod.
poster=poster.png
modversion=42-1.0.0
versionMin=42.0.0
url=
```

- `id` est l'identifiant unique du mod (sans espaces). C'est lui que retiennent
  les sauvegardes et les autres mods.
- `name` est le nom affiché dans la liste des mods.
- `poster` est relatif au dossier du mod (`42/`).

Voir [Structure du mod](structure-du-mod.html) pour le détail des champs.

## Un premier fichier Lua

Crée `Contents/mods/MonMod/42/media/lua/client/MonMod_Client.lua` :

```lua
if isServer() then return end

local function onGameStart()
    print("[MonMod] Le mod est chargé !")
end

Events.OnGameStart.Add(onGameStart)
```

Tous les fichiers `.lua` sous `media/lua/` sont chargés automatiquement : il n'y a
pas de fichier à déclarer. La ligne `if isServer() then return end` empêche le code
client de s'exécuter sur un serveur dédié (voir [Portées Lua](portees-lua.html)).

## Tester

1. Ouvre Project Zomboid, va dans **Mods**, active ton mod, puis démarre une partie.
2. Après avoir modifié un fichier, enregistre-le puis relance le jeu pour recharger
   le Lua.
3. En cas d'erreur ou pour suivre ton code, ouvre `%USERPROFILE%\Zomboid\console.txt`
   et cherche `[MonMod]` ou les messages d'erreur Lua.

## Build 41 ou Build 42 ?

| | Build 41 | Build 42 |
|---|---|---|
| Dossier du mod | `Contents/mods/MonMod/` | `Contents/mods/MonMod/42/` |
| `mod.info` | à la racine du mod | dans `42/` |
| `media/` | à la racine du mod | dans `42/` |

Ce guide et FingExampleMod ciblent le **Build 42**.

## La suite

- [Structure du mod](structure-du-mod.html) : le rôle de chaque fichier et dossier.
- [Portées Lua](portees-lua.html) : où mettre ton code et pourquoi.
- [Menus contextuels](menus-contextuels.html) : ajouter une option au clic droit.
