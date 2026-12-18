---
title: Menus contextuels
---

# Menus contextuels

Un menu contextuel est le menu qui apparaît au clic droit. On peut y ajouter des
options sur un objet de l'inventaire (`Events.OnFillInventoryObjectContextMenu`) ou
sur un objet du monde (`Events.OnFillWorldObjectContextMenu`).

## Menu d'inventaire

L'événement fournit :

- `playerNum` : index du joueur, à passer à `getSpecificPlayer(playerNum)` ;
- `context` : l'`ISContextMenu` en cours de construction ;
- `items` : la liste des entrées sélectionnées. Chaque entrée est un
  `InventoryItem`, ou une table `{ items = { ... } }` qui regroupe une pile.

```lua
if isServer() then return end

local function onFillInventoryObjectContextMenu(playerNum, context, items)
    if not context or not items then return end

    local player = getSpecificPlayer(playerNum)
    if not player then return end

    for _, entry in ipairs(items) do
        local item = entry
        if type(entry) == "table" and entry.items then
            item = entry.items[1]
        end

        if instanceof(item, "InventoryItem") and item:getFullType() == "Base.Hammer" then
            context:addOption("Exemple : agir", item, function()
                print("[Exemple] Clic sur " .. item:getFullType())
            end)
        end
    end
end

Events.OnFillInventoryObjectContextMenu.Add(onFillInventoryObjectContextMenu)
```

Points importants :

- `instanceof(item, "InventoryItem")` vérifie que l'entrée est bien un objet
  d'inventaire avant d'appeler ses méthodes.
- `item:getFullType()` renvoie le type complet, par exemple `Base.Hammer`.
- `context:addOption(texte, cible, onSelect)` crée l'option ; `onSelect` s'exécute
  quand le joueur la choisit.
- Le moteur peut passer le même objet plusieurs fois : utilise
  `item:getID()` dans une petite table pour n'ajouter qu'une option par objet.
- On peut ajouter une icône avec `option.iconTexture = getTexture(...)`.

Le fichier `Contents/mods/FingExampleMod/42/media/lua/client/FingExampleMod_Client.lua`
contient la version complète : dédoublonnage, compteur stocké dans
`item:getModData()` et icône.

## Sous-menus

Pour un sous-menu, on crée un `ISContextMenu` séparé et on l'attache à l'option :

```lua
local option = context:addOption("Exemple : choisir", nil, nil)

local sub = ISContextMenu:getNew(context)
sub:addOption("Choix A", nil, function() print("A") end)
sub:addOption("Choix B", nil, function() print("B") end)

context:addSubMenu(option, sub)
```

En Build 42, le sous-menu est rattaché au menu (`context`), pas à l'option.

## Menu du monde

Pour un clic droit sur le monde, l'événement fournit `worldObjects`, la liste des
objets sous le curseur. Le paramètre `test` indique que le jeu construit le menu
pour un test : on sort alors immédiatement.

```lua
if isServer() then return end

local function onFillWorldObjectContextMenu(playerNum, context, worldObjects, test)
    if test or not context then return end

    local player = getSpecificPlayer(playerNum)
    if not player then return end

    for _, obj in ipairs(worldObjects) do
        if instanceof(obj, "IsoObject") then
            context:addOption("Exemple : interagir", obj, function()
                print("[Exemple] Interaction sur un objet du monde.")
            end)
            break
        end
    end
end

Events.OnFillWorldObjectContextMenu.Add(onFillWorldObjectContextMenu)
```

Dans un vrai mod, tu vérifieras plutôt le type d'objet (`IsoStove`, `IsoVehicle`,
etc.) ou son nom avant d'ajouter l'option, pour qu'elle n'apparaisse pas partout.

## La suite

- [Actions temporisées](actions-temporisees.html) : lancer une action depuis une
  option de menu.
- [Traductions](traductions.html) : traduire le texte de l'option avec `getText()`.
