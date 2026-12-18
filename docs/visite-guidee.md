---
title: Visite guidée de FingExampleMod
---

# Visite guidée de FingExampleMod

*Objectif : relire le code complet de FingExampleMod et voir comment les pièces s'assemblent.*

Cette page parcourt le mod d'exemple fichier par fichier et montre comment les
briques présentées dans le guide s'assemblent à l'exécution. Garde le dossier
`Contents/mods/FingExampleMod/42/` ouvert à côté pour suivre. Pour installer la
version publiée du mod, voir [Premiers pas](premiers-pas.md).

## Le parcours d'un clic

1. Le joueur fait un clic droit sur un marteau dans son inventaire.
2. `Events.OnFillInventoryObjectContextMenu` appelle
   `onFillInventoryObjectContextMenu`.
3. Le code vérifie que l'objet est bien un `InventoryItem` de type `Base.Hammer`.
4. Il ajoute l'option « FingExampleMod: Do Example Action (N) » au menu.
5. Au clic, l'option ajoute `ISFingExampleModAction` à la file d'actions.
6. La barre de progression se remplit pendant `FingExampleMod.ACTION_TIME` ticks.
7. `perform()` incrémente `fingExampleModUses` dans `item:getModData()`, affiche un
   message et écrit dans `console.txt`.
8. Le menu suivant affiche le nouveau compteur `(N+1)`.

## `mod.info`

```text
name=FingExampleMod
id=FingExampleMod
description=Un mod d'exemple très commenté pour Project Zomboid (Build 42)...
poster=poster.png
modversion=42-1.0.0
versionMin=42.0.0
url=
```

- `id` identifie le mod de façon stable.
- `poster` pointe vers l'image de la liste des mods.
- `versionMin` indique la version minimale du jeu.

Voir [Structure du mod](structure-du-mod.md) pour tous les champs.

## `media/lua/shared/FingExampleMod_Shared.lua`

Ce fichier est chargé en premier, côté client et serveur. Il rassemble les
constantes et un petit helper partagé :

```lua
FingExampleMod = FingExampleMod or {}

FingExampleMod.ID = "FingExampleMod"
FingExampleMod.TARGET_ITEM = "Base.Hammer"
FingExampleMod.ACTION_TIME = 90
FingExampleMod.ICON = "media/ui/fingexamplemod_icon.png"

function FingExampleMod.isEnabled()
    local sv = SandboxVars and SandboxVars.FingExampleMod
    if sv and sv.Enabled ~= nil then
        return sv.Enabled == true
    end
    return true
end
```

Tout le reste du mod lit ces valeurs : changer `TARGET_ITEM` ou `ACTION_TIME` ici
suffit à modifier le comportement de l'exemple. `isEnabled()` lit l'option Sandbox
(voir [Options Sandbox](options-sandbox.md)).

## `media/lua/client/FingExampleMod_Client.lua`

Le fichier commence par le test de portée :

```lua
if isServer() then return end
```

Puis il enregistre la fonction appelée à chaque clic droit sur un objet
d'inventaire. Le cœur de l'exemple est la création de l'option :

```lua
local md = item:getModData()
local uses = md.fingExampleModUses or 0

local label = getText("ContextMenu_FingExampleMod_Action") .. " (" .. uses .. ")"

local option = context:addOption(label, item, function()
    ISTimedActionQueue.add(
        ISFingExampleModAction:new(player, item, FingExampleMod.ACTION_TIME))
end)

local tex = getTexture(FingExampleMod.ICON)
if tex then
    option.iconTexture = tex
end
```

- `getText(...)` récupère le libellé traduit (voir [Traductions](traductions.md)).
- `item:getModData()` stocke le compteur d'utilisations avec l'objet.
- `context:addOption(...)` crée l'entrée du menu.
- `ISTimedActionQueue.add(...)` lance l'action temporisée.

Le fichier contient aussi un dédoublonnage par `item:getID()` et un
`Events.OnGameStart` qui écrit dans `console.txt`.

Voir [Menus contextuels](menus-contextuels.md) pour l'événement complet.

## `media/lua/client/TimedActions/ISFingExampleModAction.lua`

L'action hérite de `ISBaseTimedAction`. Le constructeur fixe la durée :

```lua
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

Et `perform()` applique l'effet quand la barre est pleine :

```lua
function ISFingExampleModAction:perform()
    local md = self.item:getModData()
    md.fingExampleModUses = (md.fingExampleModUses or 0) + 1

    print(string.format("[%s] Action effectuée sur %s. Utilisations : %d",
        FingExampleMod.ID, self.item:getFullType(), md.fingExampleModUses))

    self.character:Say("FingExampleMod : action terminée !")

    ISBaseTimedAction.perform(self)
end
```

`isValid()` annule l'action si l'objet n'est plus dans l'inventaire.

Voir [Actions temporisées](actions-temporisees.md) pour le fichier complet.

## `media/lua/server/FingExampleMod_Server.lua`

Le fichier serveur est volontairement simple :

```lua
if isClient() then return end

print(string.format("[%s] Lua serveur chargé.", FingExampleMod.ID))

local function onServerStarted()
    print(string.format("[%s] Serveur dédié démarré.", FingExampleMod.ID))
end

Events.OnServerStarted.Add(onServerStarted)
```

Il montre le test de portée et l'utilisation d'un événement serveur. Une action
solo comme celle de l'exemple n'a pas besoin de code serveur. Pour un mod
multijoueur, c'est ici que tu traiterais les commandes envoyées par les clients
(voir [Réseau (multijoueur)](reseau.md)).

## Sandbox et traductions

L'option Sandbox est déclarée dans `media/sandbox-options.txt` :

```text
option FingExampleMod.Enabled {
    type = boolean,
    default = true,
    page = FingExampleMod,
    translation = FingExampleMod_Enabled,
}
```

Son texte est traduit dans `Translate/EN/Sandbox.json` et
`Translate/FR/Sandbox.json` :

```json
{
    "Sandbox_FingExampleMod": "FingExampleMod",
    "Sandbox_FingExampleMod_Enabled": "Activer FingExampleMod",
    "Sandbox_FingExampleMod_Enabled_tooltip": "Active ou désactive les actions d'exemple de FingExampleMod."
}
```

Et le libellé du menu est dans `Translate/EN/ContextMenu.json` et
`Translate/FR/ContextMenu.json` :

```json
{
    "ContextMenu_FingExampleMod_Action": "FingExampleMod : Action d'exemple"
}
```

## À toi de jouer

Quelques exercices pour t'approprier le code :

1. Change `FingExampleMod.TARGET_ITEM` pour cibler un autre objet (par exemple
   `Base.Screwdriver`).
2. Change `FingExampleMod.ACTION_TIME` pour raccourcir ou allonger la barre.
3. Ajoute dans `perform()` un son ou une animation (voir
   [Actions temporisées](actions-temporisees.md)).
4. Ajoute une deuxième option dans le menu, par exemple pour afficher le compteur
   dans `console.txt`.
5. Ajoute une option Sandbox qui multiplie le nombre d'utilisations
   enregistrées.
6. Ajoute une troisième langue dans `Translate/`.
