---
title: Traductions
---

# Traductions

Les traductions se trouvent dans :

`media/lua/shared/Translate/<LANGUE>/`

Par exemple `Translate/EN/` pour l'anglais et `Translate/FR/` pour le français.
Prévois au minimum l'anglais (`EN`), puis ajoute les autres langues.

Deux formats coexistent : des tables Lua dans des fichiers `.txt` (historique) et
des fichiers `.json` (plus récents). Les deux fonctionnent en Build 42.

## Textes de menus : `ContextMenu_<LANGUE>.txt`

Exemple dans `Translate/EN/ContextMenu_EN.txt` :

```lua
ContextMenu_EN = {
    ContextMenu_ExampleMod_Action = "ExampleMod: Do Example Action",
}
```

Et dans `Translate/FR/ContextMenu_FR.txt` :

```lua
ContextMenu_FR = {
    ContextMenu_ExampleMod_Action = "ExampleMod : Action d'exemple",
}
```

Dans le code, on récupère le texte avec `getText()` :

```lua
local label = getText("ContextMenu_ExampleMod_Action")
```

La clé passée à `getText()` est le nom de la variable, sans le préfixe de langue
(`ContextMenu_ExampleMod_Action`).

## Fichiers JSON

| Fichier | Contenu | Exemple de clé |
|---|---|---|
| `Sandbox.json` | noms et aides des options Sandbox | `Sandbox_MonMod_Enabled` |
| `ItemName.json` | noms d'objets personnalisés | `MonMod.Objet` |
| `UI.json` | textes d'interface | `UI_monmod_titre` |
| `Recipes.json` | noms de recettes | `MaRecette` |
| `Mod.json` | nom et description du mod | `name`, `description` |

Exemple de `Sandbox.json` (voir aussi [Options Sandbox](options-sandbox.html)) :

```json
{
    "Sandbox_ExampleMod": "ExampleMod",
    "Sandbox_ExampleMod_Enabled": "Enable ExampleMod",
    "Sandbox_ExampleMod_Enabled_tooltip": "Turns the ExampleMod example actions on or off."
}
```

Exemple de `ItemName.json` :

```json
{
    "MonMod.Objet": "Nom affiché de l'objet"
}
```

## Bonnes pratiques

- Garde les mêmes clés dans toutes les langues.
- Utilise des clés préfixées par le nom de ton mod pour éviter les collisions.
- Les fichiers `.txt` et `.json` doivent être enregistrés en UTF-8 (sans BOM) pour
  que les accents s'affichent correctement.
- Vérifie le rendu en jeu : le français et l'anglais suffisent souvent pour
  commencer.

## Dans ExampleMod

| Fichier | Rôle |
|---|---|
| `Translate/EN/ContextMenu_EN.txt` | texte anglais de l'option de menu |
| `Translate/FR/ContextMenu_FR.txt` | texte français de l'option de menu |
| `Translate/EN/Sandbox.json` | option Sandbox en anglais |
| `Translate/FR/Sandbox.json` | option Sandbox en français |

## La suite

- [Options Sandbox](options-sandbox.html)
- [Menus contextuels](menus-contextuels.html)
