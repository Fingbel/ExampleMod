---
title: Environnement de développement
---

# Environnement de développement

*Étape 10 — Objectif : installer VS Code, Umbrella et EmmyLua pour coder avec autocomplétion.*

Cette page explique pas à pas comment installer et configurer les outils pour
écrire du code de mod dans de bonnes conditions : VS Code, l'extension EmmyLua et
la bibliothèque Umbrella. Rien de tout cela n'est nécessaire pour que le mod
fonctionne en jeu : ce sont uniquement des outils de développement.

## Les outils et leur rôle

| Outil | Rôle |
|---|---|
| **VS Code** | L'éditeur de code : le logiciel dans lequel tu ouvres les fichiers et tu écris le Lua. |
| **EmmyLua** | Une extension de VS Code : l'analyseur qui comprend le Lua, vérifie les types et lit les annotations `---@`. |
| **Umbrella** | Une bibliothèque de définitions de l'API de Project Zomboid : elle apprend à EmmyLua à reconnaître `IsoPlayer`, `Events`, `ISBaseTimedAction`, etc. |
| **`.emmyrc.json`** | Le fichier de configuration qui indique à EmmyLua où se trouvent Umbrella et le code du mod. |

## 1. Installer VS Code

VS Code (Visual Studio Code) est un éditeur de code gratuit, disponible sur Windows,
macOS et Linux.

1. Télécharge-le sur https://code.visualstudio.com/
2. Installe-le normalement. Sur Windows, coche « Ajouter au PATH » si l'installateur
   le propose : cela permet d'utiliser la commande `code` dans un terminal.
3. Lance VS Code.

Quelques éléments de l'interface à connaître :

- **Explorateur** (`Ctrl+Shift+E`) : la barre latérale gauche qui affiche
  l'arborescence des fichiers et dossiers du projet ouvert.
- **Éditeur** (au centre) : le fichier ouvert, avec numéros de ligne et coloration
  du code.
- **Extensions** (`Ctrl+Shift+X`) : le panneau pour installer des extensions
  (comme EmmyLua).
- **Problèmes** (`Ctrl+Shift+M`) : la liste des erreurs et avertissements signalés
  par EmmyLua.
- **Palette de commandes** (`Ctrl+Shift+P`) : permet de rechercher et lancer
  n'importe quelle commande de VS Code.
- **Terminal intégré** (menu `Terminal` → `Nouveau terminal`) : un terminal dont tu
  n'as pas besoin pour ce mod.

Facultatif : pour avoir l'interface en français, installe le paquet de langue
(panneau **Extensions** → cherche « French Language Pack » → installe
`ms-ceintl.vscode-language-pack-fr`).

## 2. Ouvrir le dossier du mod

Ouvre le dossier de travail du mod, pas un fichier en particulier :
`Fichier > Ouvrir le dossier...`, puis sélectionne
`%USERPROFILE%\Zomboid\Workshop\FingExampleMod`.

Sur Windows, `%USERPROFILE%` correspond à `C:\Users\<TonNom>` : tu peux taper
`%USERPROFILE%` dans la barre d'adresse du dialogue pour aller directement dans ton
dossier utilisateur.

Le dossier à ouvrir est celui qui contient `workshop.txt`, `README.md`, `Contents/`
et `.emmyrc.json`. Si tu ouvres `Contents` ou un sous-dossier, les chemins relatifs
de `.emmyrc.json` ne correspondront plus et l'autocomplétion ne fonctionnera pas
correctement.

Astuce : si la commande `code` est dans ton PATH, tu peux aussi ouvrir un terminal
dans le dossier et taper `code .` (le point désigne le dossier courant).

Quelques raccourcis utiles :

| Raccourci | Action |
|---|---|
| `Ctrl+P` | ouvrir rapidement un fichier par son nom |
| `Ctrl+Shift+F` | rechercher dans tous les fichiers du dossier |
| `Ctrl+Space` | déclencher l'autocomplétion |
| `F2` | renommer un symbole partout dans le dossier |
| `F12` | aller à la définition (par exemple vers Umbrella) |
| `Ctrl+S` | enregistrer le fichier courant |

## 3. Comprendre les chemins relatifs et absolus

Un **chemin relatif** part du dossier du projet. Par exemple :
`Contents/mods/FingExampleMod/42/media/lua/client/FingExampleMod_Client.lua`.
Il fonctionne sur toutes les machines.

Un **chemin absolu** part de la racine du disque. Par exemple
`C:/Users/<TonNom>/Zomboid/Workshop/FingExampleMod/...` ou
`D:/Outils/Umbrella/library`. Il dépend de la machine et ne doit pas être écrit
dans les fichiers qui accompagnent le mod.

Règle pour ce projet : tous les chemins du mod et de la documentation sont relatifs
(ou basés sur `%USERPROFILE%`). La seule exception est `.emmyrc.json`, qui doit
pointer vers ton dossier Umbrella installé en dehors du projet.

## 4. Télécharger Umbrella

Récupère Umbrella ici : https://github.com/PZ-Umbrella/Umbrella

Décompresse l'archive où tu veux sur ta machine. Le dossier utile est `library/`
(il contient `java/`, `lua/` et `events.lua`). Note son chemin complet : tu en auras
besoin à l'étape 6.

Prends la version **stable** pour le Build 42 stable, ou la version **Unstable** si
tu travailles sur la branche instable.

## 5. Installer l'extension EmmyLua

1. Dans VS Code, ouvre le panneau **Extensions** (`Ctrl+Shift+X`).
2. Cherche `EmmyLua`.
3. Installe l'extension **EmmyLua** (éditeur `tangzx`), celle qui lit le fichier
   `.emmyrc.json`.
4. Tu n'as rien à régler dans VS Code : la configuration du projet est dans
   `.emmyrc.json`.

Extension facultative utile : **Project Zomboid Scripts**, qui colore et vérifie les
fichiers de scripts d'objets et de recettes (`.txt` sous `media/scripts/`).

## 6. Configurer `.emmyrc.json`

Le fichier `.emmyrc.json` à la racine du projet indique à l'analyseur où trouver
Umbrella et le code du mod. C'est le **seul fichier à adapter à ta machine** :
celui fourni dans ce projet contient le chemin de l'auteur du mod, à remplacer par
le tien.

Ouvre `.emmyrc.json` et remplace la valeur de `workspace.library` par le chemin
complet de ton dossier `library` d'Umbrella (celui noté à l'étape 4) :

```json
{
    "$schema": "https://raw.githubusercontent.com/EmmyLuaLs/emmylua-analyzer-rust/refs/heads/main/crates/emmylua_code_analysis/resources/schema.json",
    "workspace": {
        "library": ["C:/chemin/vers/Umbrella/library"],
        "workspaceRoots": [
            "Contents/mods/**/**/42/media/lua"
        ]
    },
    "runtime": {
        "requirePattern": [
            "shared/?.lua",
            "client/?.lua",
            "server/?.lua"
        ],
        "version": "Lua5.1"
    },
    "diagnostics": {
    }
}
```

Remarque : dans un fichier JSON, le caractère `\` doit être doublé
(`"D:\\Outils\\Umbrella\\library"`) ou remplacé par `/`
(`"D:/Outils/Umbrella/library"`). Les deux formes fonctionnent.

Les autres champs n'ont pas besoin d'être modifiés :

- `workspaceRoots` : `Contents/mods/**/**/42/media/lua` indique où se trouve le code
  Lua du mod (chemin relatif, identique chez tout le monde) ;
- `runtime.requirePattern` : `shared/?.lua`, `client/?.lua`, `server/?.lua` reproduit
  la façon dont Project Zomboid résout les `require` ;
- `runtime.version` : `Lua5.1` (Project Zomboid utilise Kahlua, basé sur Lua 5.1).

## 7. Vérifier que tout fonctionne

Ouvre un des fichiers Lua du mod (par exemple `FingExampleMod_Client.lua` avec `Ctrl+P`).
Tu dois obtenir :

- l'autocomplétion sur `item:getFullType()`, `player:getInventory()`,
  `context:addOption(...)`, etc. ;
- une info-bulle quand tu survoles une méthode ;
- « Aller à la définition » (`F12`) vers les fichiers d'Umbrella ;
- les erreurs de type signalées dans le panneau **Problèmes** (`Ctrl+Shift+M`) avant
  même de lancer le jeu.

Toutes les alertes de ce panneau ne sont pas bloquantes : certaines signalent
simplement un champ ou une fonction vanilla qui n'est pas encore décrit dans
Umbrella.

## 8. Utiliser VS Code au quotidien

1. Ouvre le dossier du projet (étape 2).
2. Ouvre un fichier avec `Ctrl+P` (par exemple `FingExampleMod_Client.lua`).
3. Écris ton code : l'autocomplétion apparaît quand tu tapes `item:` ou `player:`.
   Survole une méthode pour voir son aide. Les erreurs de type apparaissent dans le
   panneau **Problèmes** (`Ctrl+Shift+M`).
4. Enregistre avec `Ctrl+S`. Le jeu lit les fichiers sur le disque : un fichier non
   enregistré n'est pas pris en compte.
5. Lance le jeu pour tester : il lit directement ta copie de travail dans
   `%USERPROFILE%\Zomboid\Workshop\FingExampleMod`.
6. En cas de problème en jeu, ouvre `%USERPROFILE%\Zomboid\console.txt` et cherche
   les lignes qui commencent par `[FingExampleMod]` (ou les erreurs Lua).

## Les annotations EmmyLua

Les annotations sont des **commentaires** qui commencent par `---@`. Lua les ignore
à l'exécution, mais l'analyseur les lit. Les plus utiles :

| Annotation | Rôle |
|---|---|
| `---@param nom type` | type d'un paramètre de fonction |
| `---@return type` | type de retour d'une fonction |
| `---@field nom type` | champ d'une classe |
| `---@type type` | type d'une variable ou d'une globale |
| `---@class Nom : Parent` | déclare une classe (et son héritage) |
| `---@alias Nom type` | crée un alias de type |
| `---@meta` | marque un fichier de définitions (bibliothèque) |
| `---@diagnostic ...` | désactive ou force un diagnostic sur une ligne |

Quelques exemples tirés de ce mod :

```lua
---@class ISFingExampleModAction : ISBaseTimedAction
---@field character IsoPlayer
---@field item InventoryItem
ISFingExampleModAction = ISBaseTimedAction:derive("ISFingExampleModAction")
```

```lua
---@param playerNum integer
---@param context ISContextMenu
---@param items table
local function onFillInventoryObjectContextMenu(playerNum, context, items)
```

```lua
---@type string
FingExampleMod.ID = "FingExampleMod"
```

Tu peux aussi écrire `---@diagnostic disable-next-line: undefined-field` quand tu
sais qu'un champ existe mais qu'il n'est pas encore décrit dans Umbrella.
