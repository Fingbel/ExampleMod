---
title: Événements
---

# Événements

*Objectif : brancher une fonction sur un événement du jeu.*

Project Zomboid est piloté par les événements : les fichiers Lua servent surtout à
**enregistrer** des fonctions, et le jeu les appelle quand un événement survient.
C'est le mécanisme principal pour réagir au démarrage d'une partie, à un clic droit,
à une touche pressée, etc.

## Enregistrer une fonction

La forme générale est `Events.NomDeLEvenement.Add(fonction)` :

```lua
Events.OnGameStart.Add(function()
    print("[MonMod] Partie démarrée")
end)
```

La fonction reçoit les arguments propres à l'événement. Exemple avec un événement de
menu contextuel :

```lua
local function onFillInventoryObjectContextMenu(playerNum, context, items)
    -- ...
end

Events.OnFillInventoryObjectContextMenu.Add(onFillInventoryObjectContextMenu)
```

Pour ne plus réagir à un événement, retire la même fonction avec
`.Remove(fonction)`. Évite les fonctions anonymes si tu comptes la retirer plus tard :
garde-la dans une variable locale.

## Événements courants

| Événement | Quand |
|---|---|
| `Events.OnGameStart` | la partie est prête (le joueur existe) |
| `Events.OnCreatePlayer` | un joueur est créé |
| `Events.OnFillInventoryObjectContextMenu` | clic droit sur un objet de l'inventaire |
| `Events.OnFillWorldObjectContextMenu` | clic droit sur un objet du monde |
| `Events.OnPlayerUpdate` | à chaque frame (garde le code léger) |
| `Events.OnKeyPressed` | touche pressée |
| `Events.OnServerStarted` | un serveur dédié finit de démarrer |
| `Events.OnClientCommand` | le serveur reçoit une commande d'un client |
| `Events.OnServerCommand` | un client reçoit une commande du serveur |

La liste complète est décrite dans Umbrella, que ton éditeur peut afficher (voir
[Environnement de développement](environnement-dev.md)).

## Événements et portée du code

Un événement ne se déclenche que dans l'environnement où le code tourne : un
gestionnaire `OnFillInventoryObjectContextMenu` placé dans un fichier `server/` ne
sera jamais appelé. Vérifie où ton fichier est chargé (voir
[Portées Lua](portees-lua.md)) et choisis les événements en conséquence.

Les événements de réseau (`OnClientCommand` et `OnServerCommand`) obéissent à des
règles particulières : voir [Réseau (multijoueur)](reseau.md).

## Événements et ordre de chargement

Comme l'ordre de chargement des fichiers n'est pas garanti, branche ton code sur des
événements plutôt que sur l'ordre entre fichiers. De même, `getPlayer()` ne renvoie
rien au chargement d'un fichier : il n'y a pas encore de joueur. Attends
`Events.OnGameStart` ou `Events.OnCreatePlayer`.
