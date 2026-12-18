---
title: Réseau (multijoueur)
---

# Réseau (multijoueur)

*Étape 8 — Objectif : faire communiquer client et serveur et synchroniser les données modifiées.*

Le réseau (*networking*) gère les interactions client/serveur : échange de données et
de commandes pour que les deux côtés restent synchronisés. Cette page explique
comment l'implémenter ; elle ne traite pas de quand le réseau est nécessaire.

> **Depuis le Build 42.13.1**, le serveur gère la plupart de la logique (dégâts des
> joueurs, statistiques des objets, etc.). Applique donc ces changements **côté
> serveur** plutôt que côté client, puis utilise les fonctions de synchronisation
> pour synchroniser uniquement ce qui a changé.

## Client, serveur ou solo

Pour exécuter du code dans un seul environnement :

```lua
if isClient() then
    -- code exécuté côté client
elseif isServer() then
    -- code exécuté côté serveur
else
    -- code exécuté en solo
end
```

Un petit helper permet de tester le solo :

```lua
local function isSinglePlayer()
    return not isClient() and not isServer()
end
```

En solo, `isClient()` et `isServer()` valent tous les deux `false`.

### Filtres en tête de fichier

Pour qu'un fichier entier ne s'exécute que dans un environnement donné, place un
test `return` tout en haut du fichier : le reste du fichier est ignoré quand le test
est vrai.

| Le fichier doit s'exécuter… | Test à mettre en tête de fichier |
|---|---|
| côté serveur ou en solo (le plus courant) | `if isClient() then return end` |
| côté client ou en solo (ou placer le fichier dans `lua/client/`) | `if isServer() then return end` |
| côté client uniquement (pas en solo) | `if not isClient() then return end` |
| côté serveur uniquement (pas en solo) | `if not isServer() then return end` |
| en solo uniquement | `if isClient() or isServer() then return end` |

Voir [Portées Lua](portees-lua.md) pour le rôle des dossiers `shared/`, `client/` et
`server/`.

## Vérifier les droits d'admin

- Côté client : `isAdmin()`.
- Côté serveur : `IsoPlayer.getAccessLevel()` sur l'objet joueur
  (`playerObj:getAccessLevel()`).
- En solo, le joueur a les droits d'admin.

```lua
-- Côté client : le joueur est-il admin ?
-- En solo, le joueur a les droits d'admin.
local function checkClientIsAdmin()
    return isClient() and isAdmin() or isSinglePlayer()
end
```

## Le système de commandes

La méthode principale pour communiquer est le système de commandes : une commande
est envoyée d'un côté et traitée par une fonction de l'autre côté.

- Une commande est identifiée par un **module** (en général le nom de ton mod) et un
  **nom de commande**.
- Elle peut être envoyée avec ou sans paramètres, à tous les clients, à un client
  précis, ou au serveur.
- Elle est interceptée par un événement Lua : `Events.OnClientCommand` côté serveur,
  `Events.OnServerCommand` côté client.
- Les données transmises ne peuvent contenir que des **données simples** (*plain old
  data*) : chaînes, booléens, nombres et tables. Aucun objet Java comme `IsoPlayer`
  ou `InventoryContainer`.

### Client → serveur

```lua
--- CLIENT
local args = {} -- mets ici les données à envoyer
sendClientCommand("FingExampleMod", "MaCommande", args)
```

```lua
--- SERVEUR
local function onClientCommand(module, command, playerObj, args)
    if module == "FingExampleMod" then
        if command == "MaCommande" then
            -- faire quelque chose
            -- accéder aux arguments avec -> args.maValeur
            -- accéder à l'expéditeur avec playerObj
        end
    end
end

Events.OnClientCommand.Add(onClientCommand)
```

`playerObj` est l'`IsoPlayer` à l'origine de la commande : inutile donc de transmettre
son `onlineID` dans ce sens.

### Serveur → clients

À tous les clients :

```lua
local args = {}
sendServerCommand("FingExampleMod", "MaCommande", args)
```

À un client précis, en passant son `IsoPlayer` :

```lua
sendServerCommand(playerObj, "FingExampleMod", "MaCommande", args)
```

Interception côté client :

```lua
local function onServerCommand(module, command, args)
    if module == "FingExampleMod" then
        if command == "MaCommande" then
            -- faire quelque chose
            -- accéder aux arguments avec -> args.maValeur
        end
    end
end

Events.OnServerCommand.Add(onServerCommand)
```

### `onlineID` : passer un joueur

Comme on ne peut pas envoyer un `IsoPlayer` directement, on transmet son
**onlineID**, un identifiant unique associé au joueur. On le récupère avec
`player:getOnlineID()` et on retrouve le joueur de l'autre côté avec
`getPlayerByOnlineID(id)`.

```lua
--- CLIENT
-- player est un IsoPlayer
local args = { onlineID = player:getOnlineID() }
sendClientCommand("MonMod", "MaCommande", args)
```

```lua
--- SERVEUR
local function onClientCommand(module, command, playerObj, args)
    if module == "MonMod" then
        if command == "MaCommande" then
            local cible = getPlayerByOnlineID(args.onlineID)
        end
    end
end

Events.OnClientCommand.Add(onClientCommand)
```

```lua
--- SERVEUR
local args = { onlineID = playerObj:getOnlineID() }
sendServerCommand("MonMod", "MaCommande", args)
```

```lua
--- CLIENT
local function onServerCommand(module, command, args)
    if module == "MonMod" then
        if command == "MaCommande" then
            local playerObj = getPlayerByOnlineID(args.onlineID)
        end
    end
end

Events.OnServerCommand.Add(onServerCommand)
```

> L'onlineID n'est **pas persistant** : il ne peut pas servir à identifier un joueur
> ou un zombie après un chargement ou un déchargement. Pour les zombies, voir
> `PersistentOutfitID`.

## Synchroniser les changements

Les fonctions de synchronisation sont des méthodes globales de l'API Lua. Depuis le
Build 42.13.1, modifie les stats et les objets côté serveur, puis synchronise
seulement ce que tu as changé.

| Fonction | Description |
|---|---|
| `syncPlayerStats(IsoPlayer player, int syncParams)` | Synchronise différentes statistiques du joueur. `syncParams` est un entier, facile à trouver avec `CharacterStat`. |

Vérifie dans Umbrella les autres fonctions de synchronisation disponibles dans ta
version du jeu.

## Stocker des données : ModData

Pour conserver des données liées à un objet, un joueur ou le monde, utilise `ModData`
(`item:getModData()`, `ModData.getOrCreate()`, etc.). C'est le moyen indiqué pour
stocker des données personnalisées côté mod (voir le [glossaire](glossaire.md)).

## Bonnes pratiques et erreurs fréquentes

- **Ne jamais envoyer un objet Java** (`IsoPlayer`, `InventoryContainer`, etc.) dans
  `args` : uniquement des chaînes, booléens, nombres et tables. Passe par `onlineID`
  pour désigner un joueur.
- **Vérifie toujours `module` et `command`** dans le gestionnaire : toutes les
  commandes des autres mods passent aussi par ces événements.
- **Ne stocke pas un `onlineID`** pour identifier un joueur ou un zombie plus tard :
  il n'est pas persistant.
- **Applique les changements côté serveur** (dégâts, stats d'objets, etc.) depuis le
  Build 42.13.1, puis synchronise.
- **En solo, `isClient()` et `isServer()` sont `false`** : pense à `isSinglePlayer()`
  si le code doit aussi tourner en solo.

## Dans FingExampleMod

FingExampleMod est un exemple solo : il n'envoie pas encore de commandes réseau.
Cette page sert de référence quand tu veux rendre un mod multijoueur. Le fichier
`server/FingExampleMod_Server.lua` existe pour accueillir ce type de code serveur.
