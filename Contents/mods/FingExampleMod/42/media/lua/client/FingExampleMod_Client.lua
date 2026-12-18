--[[
    FingExampleMod_Client.lua  (portée "client")
    ------------------------------------------------------------------
    Le Lua "client" ne tourne que sur la machine du joueur. C'est le bon
    endroit pour l'interface, les menus contextuels, les entrées clavier
    et tout ce qui ajoute des actions temporisées à la file.

    Le dossier client/ limite déjà ce fichier au client et au solo. Le
    test ci-dessous est une sécurité recommandée : il coupe le fichier
    s'il était chargé côté serveur (où isServer() vaut true).
]]

if isServer() then return end

--[[
    OnFillInventoryObjectContextMenu se déclenche à chaque clic droit sur
    un objet de l'inventaire. Les arguments sont :
        playerNum : index du joueur ; utiliser getSpecificPlayer(playerNum)
        context   : l'ISContextMenu en cours de construction
        items     : liste d'entrées ; chaque entrée est un InventoryItem
                    ou une table { items = { ... } } qui regroupe une pile.

    On parcourt chaque entrée, on ignore tout ce qui n'est pas un
    InventoryItem, et on ajoute une option par objet correspondant.
]]
---@param playerNum integer
---@param context ISContextMenu
---@param items table
local function onFillInventoryObjectContextMenu(playerNum, context, items)
    if not context or not items then return end
    if not FingExampleMod.isEnabled() then return end

    local player = getSpecificPlayer(playerNum)
    if not player then return end

    -- Le moteur peut nous donner le même objet plusieurs fois. On suit
    -- les identifiants pour n'ajouter qu'une option par objet physique.
    local seen = {}

    ---@param item any
    local function offer(item)
        if not instanceof(item, "InventoryItem") then return end
        if item:getFullType() ~= FingExampleMod.TARGET_ITEM then return end

        local key = tostring(item:getID())
        if seen[key] then return end
        seen[key] = true

        -- On lit le compteur enregistré pour que le libellé rappelle au joueur
        -- ce qui s'est déjà passé.
        local md = item:getModData()
        local uses = md.fingExampleModUses or 0

        local label = getText("ContextMenu_FingExampleMod_Action") .. " (" .. uses .. ")"

        -- context:addOption(texte, cible, onSelect) crée l'entrée cliquable.
        -- onSelect s'exécute quand le joueur la choisit ; c'est là qu'on
        -- met l'action temporisée en file d'attente.
        local option = context:addOption(label, item, function()
            ISTimedActionQueue.add(
                ISFingExampleModAction:new(player, item, FingExampleMod.ACTION_TIME))
        end)

        -- Icône facultative (Build 42 accepte option.iconTexture).
        local tex = getTexture(FingExampleMod.ICON)
        if tex then
            option.iconTexture = tex
        end
    end

    for _, entry in ipairs(items) do
        if type(entry) == "table" and type(entry.items) == "table" then
            for _, sub in ipairs(entry.items) do
                offer(sub)
            end
        else
            offer(entry)
        end
    end
end

Events.OnFillInventoryObjectContextMenu.Add(onFillInventoryObjectContextMenu)

--[[
    Autres événements client utiles à essayer :
        Events.OnFillWorldObjectContextMenu  : clic droit sur le monde
        Events.OnKeyPressed                  : raccourcis clavier
        Events.OnPlayerUpdate                : logique à chaque frame (coûteuse)
        Events.OnGameStart                   : une fois le monde prêt

    Ci-dessous, un petit gestionnaire OnGameStart pour confirmer dans
    console.txt que le mod s'est chargé.
]]
local function onGameStart()
    print(string.format("[%s] Client prêt. Clic droit sur un %s dans l'inventaire.",
        FingExampleMod.ID, FingExampleMod.TARGET_ITEM))
end

Events.OnGameStart.Add(onGameStart)
