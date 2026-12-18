---
title: Portées Lua
---

# Portées Lua

*Étape 3 — Objectif : savoir où placer son code selon qu'il tourne côté client, serveur ou les deux.*

## Le jeu charge tout automatiquement

Tous les fichiers `.lua` placés sous `media/lua/` sont chargés automatiquement,
selon leur dossier : il n'y a pas de liste à tenir. En revanche, l'ordre exact entre
fichiers n'est pas
garanti : ne compte pas sur un fichier pour définir une globale avant un autre.
Range tes données dans une table dédiée et branche ton code sur des événements
(`Events.OnGameStart`, etc.) plutôt que sur l'ordre de chargement.

## Les trois portées

| Portée | Chargée sur | Sert à |
|---|---|---|
| `shared/` | client, serveur et solo (en premier) | constantes, fonctions utilitaires, logique partagée |
| `client/` | client et solo | interface, menus contextuels, entrées clavier, actions temporisées |
| `server/` | serveur et solo | validation, sauvegarde, apparition du butin |

En solo, le jeu fait tourner les deux côtés localement : les trois dossiers sont donc
chargés.

## Les gardes `isServer()` et `isClient()`

Quand un fichier doit tourner dans un environnement plus restreint que son dossier
(par exemple un fichier `shared/` réservé au serveur, ou du code qui ne doit pas
tourner en solo), on place un test en tête de fichier. Le `return` coupe tout le
reste du fichier : les fonctions et variables qu'il contient ne sont pas définies.

| Le fichier doit s'exécuter… | Test à placer en tête |
|---|---|
| côté serveur ou en solo (le plus courant) | `if isClient() then return end` |
| côté client ou en solo (ou placer le fichier dans `lua/client/`) | `if isServer() then return end` |
| côté client uniquement (pas en solo) | `if not isClient() then return end` |
| côté serveur uniquement (pas en solo) | `if not isServer() then return end` |
| en solo uniquement | `if isClient() or isServer() then return end` |

Dans un fichier `client/` :

```lua
if isServer() then return end
```

Dans un fichier `server/` :

```lua
if isClient() then return end
```

À l'intérieur d'un même fichier, on peut aussi choisir un bloc selon
l'environnement :

```lua
if isClient() then
    -- code exécuté côté client
elseif isServer() then
    -- code exécuté côté serveur
else
    -- code exécuté en solo
end
```

En solo, `isServer()` et `isClient()` valent tous les deux `false`. Pour tester le
solo, un helper suffit :

```lua
local function isSinglePlayer()
    return not isClient() and not isServer()
end
```

Pour vérifier si un joueur est admin : `isAdmin()` côté client et
`IsoPlayer.getAccessLevel()` côté serveur (voir [Réseau (multijoueur)](reseau.md)).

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
[Environnement de dev](environnement-dev.md)).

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
- Croire que `isClient()` ou `isServer()` vaut `true` en solo : les deux valent
  `false`, d'où le helper `isSinglePlayer()`.
- Utiliser `if not isClient() then return end` pour un fichier qui doit aussi
  tourner en solo : ce test exclut le solo.
- Appeler `getPlayer()` au chargement du fichier : il n'y a pas encore de joueur.
  Attends `Events.OnGameStart` ou `Events.OnCreatePlayer`.
- Créer des globales sans préfixe.
