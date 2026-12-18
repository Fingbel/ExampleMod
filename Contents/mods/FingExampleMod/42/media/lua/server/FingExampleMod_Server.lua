--[[
    FingExampleMod_Server.lua  (portée "server")
    ------------------------------------------------------------------
    Le Lua "serveur" s'exécute sur le serveur dédié (et en solo, où les
    deux côtés tournent localement). C'est là que tu décides de ce qui
    fait autorité : valider les actions, sauvegarder l'état du monde,
    faire apparaître du butin et communiquer avec les clients.

    Le test ci-dessous empêche ce fichier de s'exécuter sur un client
    multijoueur.

    Pour une action solo simple, tu n'as souvent besoin d'aucun code
    serveur. Ce fichier existe pour montrer où va le code serveur.
]]

if isClient() then return end

print(string.format("[%s] Lua serveur chargé.", FingExampleMod.ID))

--[[
    OnServerStarted se déclenche une fois quand un serveur dédié finit de
    démarrer. En solo il peut ne jamais se déclencher, ce n'est pas grave :
    le print ci-dessus prouve déjà que le fichier est chargé.
]]
local function onServerStarted()
    print(string.format("[%s] Serveur dédié démarré.", FingExampleMod.ID))
end

Events.OnServerStarted.Add(onServerStarted)
