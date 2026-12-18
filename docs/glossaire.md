---
title: Glossaire
---

# Glossaire

## Outils

- **Éditeur de code** : logiciel pour écrire du code (ici VS Code).
- **VS Code** : Visual Studio Code, l'éditeur de code gratuit utilisé dans ce guide.
- **Extension** : module qui ajoute des fonctionnalités à VS Code (ici EmmyLua).
- **Analyseur** : programme qui lit ton code sans l'exécuter pour repérer les
  erreurs et fournir l'autocomplétion (ici EmmyLua).
- **EmmyLua** : l'extension et l'analyseur Lua qui lit `.emmyrc.json` et les
  annotations `---@`.
- **Umbrella** : bibliothèque de définitions de l'API de Project Zomboid, utilisée
  par l'analyseur pour connaître les classes et fonctions du jeu.
- **Annotation EmmyLua** : un commentaire spécial `---@...` lu par l'analyseur
  (`---@param`, `---@return`, `---@class`, etc.).

## Modding Project Zomboid

- **Mod** : dossier superposé au jeu par-dessus le contenu de base.
- **Build 42** : version actuelle du jeu, qui range le contenu du mod dans un
  dossier `42/`.
- **Copie de travail** : ta version locale du mod, dans
  `%USERPROFILE%\Zomboid\Workshop\<NomDuMod>`. Le jeu la lit directement.
- **Workshop** : la plateforme Steam où les mods sont publiés et téléchargés.
- **`Contents/mods/<Mod>/42/`** : dossier contenant le mod lui-même.
- **`mod.info`** : fiche d'identité du mod (`id`, `name`, `modversion`, etc.).
- **`workshop.txt`** : fiche de publication Steam Workshop (titre, description,
  visibilité, `id=`).
- **`preview.png` / `poster.png`** : images du mod (page Workshop / liste des mods).

## Lua et API

- **API** : l'ensemble des fonctions et classes que le jeu met à disposition du Lua
  (`IsoPlayer`, `Events`, `getText`, etc.).
- **Portée (`shared/`, `client/`, `server/`)** : endroit où placer un fichier Lua
  selon qu'il doit tourner côté client, côté serveur, ou les deux.
- **`isClient()` / `isServer()`** : tests d'environnement ; en solo, les deux valent
  `false`.
- **Solo (`isSinglePlayer`)** : helper `not isClient() and not isServer()`.
- **Commande réseau** : message échangé entre client et serveur avec
  `sendClientCommand` / `sendServerCommand`, traité par `Events.OnClientCommand` /
  `Events.OnServerCommand`.
- **Module / nom de commande** : identifiants d'une commande réseau ; le module est
  en général le nom du mod.
- **Données simples (POD)** : seuls types transmissibles dans une commande
  (chaînes, booléens, nombres, tables), à l'exclusion des objets Java.
- **`onlineID`** : identifiant temporaire d'un joueur ou d'un zombie en
  multijoueur (`player:getOnlineID()`, `getPlayerByOnlineID(id)`) ; non persistant.
- **`PersistentOutfitID`** : identifiant persistant pour les zombies, à utiliser à la
  place de l'`onlineID`.
- **Synchronisation (`syncPlayerStats`)** : fonction globale de l'API Lua pour
  synchroniser des stats modifiées côté serveur (`CharacterStat` pour les
  paramètres).
- **Admin (`isAdmin()`, `IsoPlayer.getAccessLevel()`)** : vérification des droits
  d'admin, respectivement côté client et côté serveur.
- **Événement** : signal émis par le jeu (`Events.OnGameStart`, etc.) auquel on
  branche une fonction.
- **Menu contextuel** : menu du clic droit (inventaire ou monde).
- **Action temporisée (*TimedAction*)** : action avec barre de progression,
  dérivée de `ISBaseTimedAction`.
- **Tick** : unité de temps du jeu ; environ 30 ticks par seconde.
- **`getText()`** : fonction qui renvoie un texte traduit à partir d'une clé.
- **`ModData`** : données personnalisées sauvegardées avec un objet, un joueur ou
  le monde (`item:getModData()`, `ModData.getOrCreate()`).
- **Sandbox** : les options de partie configurables par les joueurs
  (`sandbox-options.txt`, `SandboxVars`).

## Chemins et fichiers

- **Chemin relatif** : part du dossier du projet
  (`Contents/mods/FingExampleMod/...`). Fonctionne sur toutes les machines.
- **Chemin absolu** : part de la racine du disque (`C:/...`, `D:/...`). Dépend de
  la machine ; à réserver à `.emmyrc.json`.
- **`%USERPROFILE%`** : variable Windows qui correspond au dossier utilisateur
  (`C:\Users\<TonNom>`).
- **`console.txt`** : journal de Project Zomboid, où apparaissent les `print()` et
  les erreurs Lua (`%USERPROFILE%\Zomboid\console.txt`).
- **UTF-8 sans BOM** : encodage recommandé pour les fichiers texte, en particulier
  les traductions.
