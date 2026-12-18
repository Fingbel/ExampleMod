--[[
    FingExampleMod_Shared.lua  (portée "shared")
    ------------------------------------------------------------------
    Les fichiers "shared" sont chargés à la fois sur le client et sur le
    serveur, et AVANT les fichiers client/ et server/. C'est l'endroit
    idéal pour :
        * les constantes (ID, durées, noms d'objets)
        * les petites fonctions utilitaires communes aux deux côtés
        * les tables d'état partagées

    ATTENTION : chaque globale que tu crées est visible par tous les mods.
    Pour éviter les collisions, regroupe tes données dans une seule table
    qui te sert d'espace de noms (ici : FingExampleMod).

    Les lignes qui commencent par "---@" sont des annotations EmmyLua.
    Elles sont lues par l'analyseur (Umbrella / EmmyLua), pas par le jeu.
    Voir la section "Umbrella et EmmyLua" du README.md.
]]

-- Table principale du mod (espace de noms). La forme "FingExampleMod = FingExampleMod or {}"
-- évite d'écraser la table si le fichier est chargé plusieurs fois.
FingExampleMod = FingExampleMod or {}

---Identifiant du mod, utilisé dans les messages de log.
---@type string
FingExampleMod.ID = "FingExampleMod"

---Objet du jeu sur lequel apparaît l'option du menu contextuel.
---Format "Module.Type", exactement ce que renvoie item:getFullType().
---@type string
FingExampleMod.TARGET_ITEM = "Base.Hammer"

---Durée de l'action temporisée, en ticks.
---30 ticks correspondent à environ 1 seconde dans Project Zomboid.
---@type integer
FingExampleMod.ACTION_TIME = 90

---Texture affichée à gauche de l'option du menu contextuel.
---@type string
FingExampleMod.ICON = "media/ui/fingexamplemod_icon.png"

---Lit l'option Sandbox du mod, avec true par défaut si la table
---SandboxVars n'est pas encore disponible (par exemple sur le menu principal).
---@return boolean
function FingExampleMod.isEnabled()
    local sv = SandboxVars and SandboxVars.FingExampleMod
    if sv and sv.Enabled ~= nil then
        return sv.Enabled == true
    end
    return true
end
