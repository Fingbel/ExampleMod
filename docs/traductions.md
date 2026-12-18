---
title: Traductions
---

# Traductions

Les traductions se trouvent dans :

`media/lua/shared/Translate/<LANGUE>/`

Par exemple `Translate/EN/` pour l'anglais et `Translate/FR/` pour le français.
En Build 42, les fichiers de traduction sont des fichiers **JSON**.

> **Attention aux vieux mods.** Les fichiers `.txt` (tables Lua comme
> `ContextMenu_EN.txt` ou `IG_UI_EN.txt`) appartiennent à l'ancien format. Des mods
> du Workshop non mis à jour en contiennent encore : ne t'en inspire pas. Pour voir
> le format actuel, ouvre les fichiers de traduction du jeu de base, sous
> `media/lua/shared/Translate/EN/` dans le dossier d'installation du jeu.

## Fichiers JSON par usage

| Fichier | Contenu | Exemple de clé |
|---|---|---|
| `ContextMenu.json` | textes des menus contextuels | `ContextMenu_MonMod_Action` |
| `IG_UI.json` | textes d'interface en jeu | `IGUI_MonMod_Message` |
| `ItemName.json` | noms d'objets personnalisés | `MonMod.Objet` |
| `UI.json` | textes d'interface | `UI_monmod_titre` |
| `Sandbox.json` | noms et aides des options Sandbox | `Sandbox_MonMod_Enabled` |
| `Recipes.json` | noms de recettes | `MaRecette` |
| `Mod.json` | nom et description du mod | `name`, `description` |

Tous ces fichiers vont dans le dossier de la langue, par exemple
`Translate/EN/` et `Translate/FR/`.

## Textes de menus : `ContextMenu.json`

Exemple dans `Translate/EN/ContextMenu.json` :

```json
{
    "ContextMenu_ExampleMod_Action": "ExampleMod: Do Example Action"
}
```

Et dans `Translate/FR/ContextMenu.json` :

```json
{
    "ContextMenu_ExampleMod_Action": "ExampleMod : Action d'exemple"
}
```

Dans le code, on récupère le texte avec `getText()` :

```lua
local label = getText("ContextMenu_ExampleMod_Action")
```

La clé passée à `getText()` est exactement la clé JSON
(`ContextMenu_ExampleMod_Action`).

## Noms d'objets : `ItemName.json`

```json
{
    "MonMod.Objet": "Nom affiché de l'objet"
}
```

La clé est le type complet de l'objet (`Module.Objet`).

## Interface : `IG_UI.json` et `UI.json`

```json
{
    "IGUI_MonMod_Message": "Texte affiché"
}
```

Les clés commencent en général par le préfixe attendu par le jeu (`IGUI_`, `UI_`).

## Sandbox : `Sandbox.json`

```json
{
    "Sandbox_ExampleMod": "ExampleMod",
    "Sandbox_ExampleMod_Enabled": "Enable ExampleMod",
    "Sandbox_ExampleMod_Enabled_tooltip": "Turns the ExampleMod example actions on or off."
}
```

Voir [Options Sandbox](options-sandbox.html) pour le détail des clés et de leur
lien avec `sandbox-options.txt`.

## Bonnes pratiques

- Fournis toujours l'anglais (`EN`) au minimum ; les autres langues sont
  optionnelles.
- Garde exactement les mêmes clés dans toutes les langues.
- Préfixe les clés avec le nom de ton mod pour éviter les collisions.
- Le JSON doit être valide : guillemets doubles, pas de virgule en trop avant une
  accolade fermante.
- Enregistre les fichiers en UTF-8 (sans BOM) pour que les accents s'affichent
  correctement.
- Vérifie le rendu en jeu après modification.

## Dans ExampleMod

| Fichier | Rôle |
|---|---|
| `Translate/EN/ContextMenu.json` | texte anglais de l'option de menu |
| `Translate/FR/ContextMenu.json` | texte français de l'option de menu |
| `Translate/EN/Sandbox.json` | option Sandbox en anglais |
| `Translate/FR/Sandbox.json` | option Sandbox en français |

## La suite

- [Options Sandbox](options-sandbox.html)
- [Menus contextuels](menus-contextuels.html)
