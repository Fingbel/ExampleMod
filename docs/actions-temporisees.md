---
title: Actions temporisées
---

# Actions temporisées

Une *TimedAction* fournit la barre de progression et le comportement « s'annule si
le joueur bouge ou change d'action » sans avoir à le coder. Dans Project Zomboid,
presque chaque interaction du type « maintenir pour faire quelque chose » est une
`ISTimedAction`.

## Le principe

On hérite de la classe de base `ISBaseTimedAction` :

| Méthode | Rôle |
|---|---|
| `isValid()` | l'action peut-elle continuer ? `false` = annulation |
| `start()` | appelé une fois au démarrage de la barre |
| `update()` | appelé à chaque tick pendant que la barre se remplit |
| `stop()` | appelé si l'action est annulée ou interrompue |
| `perform()` | appelé quand la barre est pleine : effet réel |
| `new(...)` | constructeur |

On l'ajoute à la file en jeu avec :

```lua
ISTimedActionQueue.add(ISMonAction:new(player, item, 90))
```

## Exemple complet

Le fichier `Contents/mods/FingExampleMod/42/media/lua/client/TimedActions/ISFingExampleModAction.lua` :

```lua
require "TimedActions/ISBaseTimedAction"

---@class ISFingExampleModAction : ISBaseTimedAction
---@field character IsoPlayer
---@field item InventoryItem
ISFingExampleModAction = ISBaseTimedAction:derive("ISFingExampleModAction")

---L'action reste valide tant que l'objet cible est toujours porté.
---@return boolean
function ISFingExampleModAction:isValid()
    return self.character:getInventory():contains(self.item)
end

function ISFingExampleModAction:start()
    -- C'est ici qu'on lance animations et sons.
end

function ISFingExampleModAction:update()
    -- La progression est disponible via self:getJobDelta(), de 0 à 1.
end

function ISFingExampleModAction:stop()
    -- L'action a été annulée ou interrompue.
    ISBaseTimedAction.stop(self)
end

function ISFingExampleModAction:perform()
    -- La barre est pleine : c'est ici qu'on applique l'effet réel.
    local md = self.item:getModData()
    md.fingExampleModUses = (md.fingExampleModUses or 0) + 1

    print(string.format("[%s] Action effectuée sur %s. Utilisations : %d",
        FingExampleMod.ID, self.item:getFullType(), md.fingExampleModUses))

    self.character:Say("FingExampleMod : action terminée !")

    -- TOUJOURS appeler le perform de base en dernier.
    ISBaseTimedAction.perform(self)
end

---@param character IsoPlayer
---@param item InventoryItem
---@param time integer durée en ticks
---@return ISFingExampleModAction
function ISFingExampleModAction:new(character, item, time)
    local o = ISBaseTimedAction.new(self, character)
    o.character = character
    o.item = item
    o.maxTime = time

    if character:isTimedActionInstant() then
        o.maxTime = 1
    end
    return o
end
```

## Détails utiles

- **Durée** : `maxTime` est exprimé en ticks ; 30 ticks correspondent à environ
  une seconde. `character:isTimedActionInstant()` respecte l'option « actions
  instantanées » (accessibilité/débogage).
- **Progression** : dans `update()`, `self:getJobDelta()` renvoie un nombre entre
  0 et 1. Pratique pour déclencher un son ou un effet à mi-parcours.
- **Animation** : `self:setActionAnim("Craft")` (ou
  `self:setActionAnim(CharacterActionAnims.Craft)`) joue une animation pendant
  l'action.
- **Son** : on peut jouer un son via l'émetteur du personnage
  (`self.character:getEmitter():playSound("NomDuSon")`) et l'arrêter dans `stop()`.
- **Toujours** appeler `ISBaseTimedAction.stop(self)` dans `stop()` et
  `ISBaseTimedAction.perform(self)` à la fin de `perform()`, sinon la file
  d'actions ne passe pas à la suite.
- **`isValid()`** est appelé régulièrement : si tu vérifies que l'objet est
  toujours dans l'inventaire, l'action s'annule proprement quand le joueur le
  lâche.

## Lancer l'action

Depuis une option de menu contextuel, par exemple :

```lua
context:addOption("Exemple : agir", item, function()
    ISTimedActionQueue.add(
        ISFingExampleModAction:new(player, item, FingExampleMod.ACTION_TIME))
end)
```

Voir [Menus contextuels](menus-contextuels.html) pour le contexte complet.

## La suite

- [Traductions](traductions.html)
- [Visite guidée de FingExampleMod](visite-guidee.html)
- [Environnement de dev](environnement-dev.html) : les annotations `---@` et
  l'autocomplétion sur `ISBaseTimedAction`.
