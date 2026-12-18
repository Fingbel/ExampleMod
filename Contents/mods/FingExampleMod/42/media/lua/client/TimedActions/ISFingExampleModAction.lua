--[[
    ISFingExampleModAction.lua  (client/TimedActions)
    ------------------------------------------------------------------
    Une TimedAction te donne la barre de progression et le comportement
    « s'annule si le joueur bouge ou change d'action » sans avoir à le
    coder. Dans Project Zomboid, presque chaque interaction du type
    « maintenir pour faire quelque chose » est une ISTimedAction.

    On hérite de la classe de base ISBaseTimedAction :
        * isValid()  : l'action peut-elle continuer ? false = annulation.
        * start()    : appelé une fois au démarrage de la barre.
        * update()   : appelé à chaque tick pendant que la barre se remplit.
        * stop()     : appelé si l'action est annulée/interrompue.
        * perform()  : appelé quand la barre est pleine : effet réel.
        * new(...)   : constructeur.

    On la met en file d'attente en jeu avec :
        ISTimedActionQueue.add(ISFingExampleModAction:new(player, item, ticks))

    Les annotations "---@" sont lues par Umbrella / EmmyLua pour donner
    l'autocomplétion et vérifier les types (voir README.md).
]]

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
    -- C'est ici qu'on lance animations et sons. Laissé vide pour que l'exemple reste silencieux.
    -- Exemple : self:setActionAnim("Craft")
end

function ISFingExampleModAction:update()
    -- La progression est disponible via self:getJobDelta(), de 0 à 1.
    -- Exemple : jouer un son en boucle tant que la progression < 0.5.
end

function ISFingExampleModAction:stop()
    -- L'action a été annulée ou interrompue. Nettoyer ce que start() a lancé.
    ISBaseTimedAction.stop(self)
end

function ISFingExampleModAction:perform()
    -- La barre est pleine : c'est ici qu'on applique l'effet réel.
    local md = self.item:getModData()
    md.fingExampleModUses = (md.fingExampleModUses or 0) + 1

    print(string.format("[%s] Action effectuée sur %s. Utilisations : %d",
        FingExampleMod.ID, self.item:getFullType(), md.fingExampleModUses))

    -- Retour visible en jeu : une bulle de dialogue au-dessus du personnage.
    self.character:Say("FingExampleMod : action terminée !")

    -- TOUJOURS appeler le perform de base en dernier, pour que la file passe à la suite.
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

    -- Respecter l'option « actions instantanées » (accessibilité/débogage).
    if character:isTimedActionInstant() then
        o.maxTime = 1
    end
    return o
end
