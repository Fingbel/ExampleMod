---
title: Accueil
---

# Modding Project Zomboid

Bienvenue ! Cette documentation accompagne **FingExampleMod**, un mod d'exemple très commenté pour
**Project Zomboid (Build 42)**, et rassemble des notes pour apprendre à modder le
jeu pas à pas.

Le code complet de l'exemple se trouve dans le projet, sous
`Contents/mods/FingExampleMod/42/`.

## Le guide

Tout au long du guide, **FingExampleMod** sert de fil rouge : chaque notion est
illustrée par un extrait du mod, et la visite guidée reprend le code fichier par
fichier.

| Page | Contenu |
|---|---|
| [Premiers pas](premiers-pas.html) | Ce qu'est un mod, comment le jeu le charge, premier mod. |
| [Structure du mod](structure-du-mod.html) | Arborescence, `mod.info`, `workshop.txt`, dossiers de `media/`. |
| [Portées Lua](portees-lua.html) | `shared/`, `client/`, `server/` et les gardes `isServer()` / `isClient()`. |
| [Menus contextuels](menus-contextuels.html) | Ajouter des options au clic droit (inventaire et monde). |
| [Actions temporisées](actions-temporisees.html) | Le schéma `ISBaseTimedAction` et la barre de progression. |
| [Traductions](traductions.html) | `ContextMenu.json`, `Sandbox.json`, `getText()`, EN/FR. |
| [Options Sandbox](options-sandbox.html) | `sandbox-options.txt`, `SandboxVars`, traduction. |
| [Visite guidée de FingExampleMod](visite-guidee.html) | Le code de l'exemple fichier par fichier et son exécution. |
| [Environnement de dev](environnement-dev.html) | VS Code, Umbrella, EmmyLua et `.emmyrc.json`. |
| [Publier](publier.html) | Envoyer le mod sur le Workshop et gérer les versions. |
| [Glossaire](glossaire.html) | Les termes techniques du modding. |

## Parcours conseillé

1. [Premiers pas](premiers-pas.html) et [Structure du mod](structure-du-mod.html)
   pour créer un mod minimal.
2. [Portées Lua](portees-lua.html) pour savoir où placer ton code.
3. [Menus contextuels](menus-contextuels.html) puis
   [Actions temporisées](actions-temporisees.html) pour ajouter une interaction.
4. [Traductions](traductions.html) et [Options Sandbox](options-sandbox.html) pour
   rendre le mod agréable à utiliser.
5. [Visite guidée de FingExampleMod](visite-guidee.html) pour assembler le tout.
6. [Environnement de développement](environnement-dev.html) pour coder avec
   l'autocomplétion, puis [Publier](publier.html).

## Ce que fait FingExampleMod

Une fois le mod activé, fais un clic droit sur un **marteau** (Hammer) dans ton
inventaire :

- `FingExampleMod: Do Example Action (0)` apparaît dans le menu ;
- un clic lance une barre de progression d'environ 3 secondes (une *TimedAction*) ;
- quand la barre est pleine, le libellé passe à `(1)` et le personnage dit
  « FingExampleMod : action terminée ! » ;
- `console.txt` reçoit des lignes `[FingExampleMod]` qui confirment l'exécution.

Aucune autre partie du jeu n'est modifiée : le mod peut être activé sur n'importe
quelle sauvegarde sans risque.

## Avertissement

Ce guide est écrit pour le **Build 42** de Project Zomboid. Le Build 41 utilise une
arborescence différente (voir [Structure du mod](structure-du-mod.html)).
