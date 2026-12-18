---
title: Portées Lua
---

# Portées Lua

## Le jeu charge tout automatiquement

Tous les fichiers `.lua` placés sous `media/lua/` sont chargés au démarrage : il
n'y a pas de liste à tenir. En revanche, l'ordre exact entre fichiers n'est pas
garanti : ne compte pas sur un fichier pour définir une globale avant un autre.
Range tes données dans une table dédiée et branche ton code sur des événements
(`Events.OnGameStart`, etc.) plutôt que sur l'ordre de chargement.

## Les trois portées

| Portée | S'exécute sur | Sert à |
|---|---|---|
| `shared/` | client et serveur, en premier | constantes, fonctions utilitaires, logique partagée |
| `client/` | le jeu du joueur uniquement | interface, menus contextuels, entrées clavier, actions temporisées |
| `server/` | le serveur (et l'hôte en solo) | validation, sauvegarde, apparition du butin |

En solo, le jeu fait tourner les deux côtés localement.

## Les gardes `isServer()` et `isClient()`

Le jeu charge tous les fichiers, y compris sur un serveur dédié ou un client
multijoueur. Pour éviter que du code d'interface tourne sur le serveur (ou
l'inverse), on place un test en tête de fichier.

Dans un fichier `client/` :

```lua
if isServer() then return end
```

Dans un fichier `server/` :

```lua
if isClient() then return end
```

En solo, `isServer()` et `isClient()` valent tous les deux `false` : les fichiers
`client/` et `server/` s'exécutent donc normalement.

## Le code utile passe par les événements

Les fichiers Lua sont surtout là pour **enregistrer** des fonctions. Le jeu les
appelle quand un événement survient :

```lua
Events.OnGameStart.Add(function()
    print("[MonMod] Partie démarrée")
end)
```

Quelques événements courants :

| Événement | Quand |
|---|---|
| `Events.OnGameStart` | la partie est prête (le joueur existe) |
| `Events.OnFillInventoryObjectContextMenu` | clic droit sur un objet de l'inventaire |
| `Events.OnFillWorldObjectContextMenu` | clic droit sur un objet du monde |
| `Events.OnPlayerUpdate` | à chaque frame (garde le code léger) |
| `Events.OnKeyPressed` | touche pressée |

La liste complète est décrite dans Umbrella, que ton éditeur peut afficher (voir
[Environnement de dev](environnement-dev.html)).

## Éviter de polluer les globales

Chaque globale que tu crées est visible par tous les mods. Préfixe tes noms ou,
mieux, regroupe tout dans une seule table :

```lua
MonMod = MonMod or {}

MonMod.ID = "MonMod"
MonMod.TARGET_ITEM = "Base.Hammer"

function MonMod.isEnabled()
    return true
end
```

La forme `MonMod = MonMod or {}` évite d'écraser la table si le fichier est chargé
plusieurs fois.

## `require`

Pour réutiliser un fichier Lua, utilise `require` avec un chemin relatif à
`media/lua/` :

```lua
require "TimedActions/ISBaseTimedAction"
```

## Dans FingExampleMod

| Fichier | Portée | Rôle |
|---|---|---|
| `shared/FingExampleMod_Shared.lua` | shared | table `FingExampleMod`, constantes, helper Sandbox |
| `client/FingExampleMod_Client.lua` | client | menu contextuel d'inventaire, log de démarrage |
| `client/TimedActions/ISFingExampleModAction.lua` | client | action temporisée |
| `server/FingExampleMod_Server.lua` | server | exemple de code serveur |

## Erreurs fréquentes

- Mettre `if isServer() then return end` dans un fichier `shared/` : le code ne
  tournerait pas côté serveur.
- Oublier le garde dans un fichier `client/` ou `server/`.
- Appeler `getPlayer()` au chargement du fichier : il n'y a pas encore de joueur.
  Attends `Events.OnGameStart` ou `Events.OnCreatePlayer`.
- Créer des globales sans préfixe.

## La suite

- [Menus contextuels](menus-contextuels.html)
- [Actions temporisées](actions-temporisees.html)
