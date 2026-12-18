---
title: Options Sandbox
---

# Options Sandbox

Les options Sandbox sont les réglages que les joueurs choisissent à la création
d'une partie (dans la catégorie de ton mod). Elles se déclarent dans
`media/sandbox-options.txt` et se lisent dans le code via `SandboxVars`.

## Déclarer une option

Fichier `Contents/mods/FingExampleMod/42/media/sandbox-options.txt` :

```text
VERSION = 1,

option FingExampleMod.Enabled {
    type = boolean,
    default = true,
    page = FingExampleMod,
    translation = FingExampleMod_Enabled,
}
```

- `option <Mod>.<Nom>` : l'option apparaît dans `SandboxVars.<Mod>.<Nom>`.
- `type` : `boolean` ou `integer` (avec `min` et `max` pour un entier).
- `default` : valeur par défaut.
- `page` : nom de la page (catégorie) dans l'écran Sandbox.
- `translation` : clé de traduction (voir plus bas).

Exemple d'option entière :

```text
option MonMod.Chance {
    type = integer,
    min = 0,
    max = 100,
    default = 30,
    page = MonMod,
    translation = MonMod_Chance,
}
```

## Lire la valeur dans le code

```lua
local sv = SandboxVars and SandboxVars.FingExampleMod
if sv and sv.Enabled ~= nil then
    return sv.Enabled == true
end
return true
```

Le test `SandboxVars and ...` évite une erreur si la table n'est pas encore
disponible (par exemple sur le menu principal). C'est la fonction
`FingExampleMod.isEnabled()` de `FingExampleMod_Shared.lua`.

## Traduire l'option

Dans `media/lua/shared/Translate/EN/Sandbox.json` :

```json
{
    "Sandbox_FingExampleMod": "FingExampleMod",
    "Sandbox_FingExampleMod_Enabled": "Enable FingExampleMod",
    "Sandbox_FingExampleMod_Enabled_tooltip": "Turns the FingExampleMod example actions on or off."
}
```

- `Sandbox_<page>` : nom de la catégorie.
- `Sandbox_<Mod>_<Option>` : nom de l'option.
- `Sandbox_<Mod>_<Option>_tooltip` : aide affichée sous l'option.

Et dans `Translate/FR/Sandbox.json` :

```json
{
    "Sandbox_FingExampleMod": "FingExampleMod",
    "Sandbox_FingExampleMod_Enabled": "Activer FingExampleMod",
    "Sandbox_FingExampleMod_Enabled_tooltip": "Active ou désactive les actions d'exemple de FingExampleMod."
}
```

## Bonnes pratiques

- Préfixe le nom de l'option avec l'identifiant de ton mod.
- Donne une valeur par défaut raisonnable : l'option doit fonctionner sans
  configuration.
- Pense au mode multijoueur : la valeur fait autorité côté serveur, mais le client
  doit pouvoir la lire pour adapter son affichage.
- Ajoute toujours la traduction anglaise (`EN`).

## La suite

- [Traductions](traductions.html)
- [Structure du mod](structure-du-mod.html)
