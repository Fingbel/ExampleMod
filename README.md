# FingExampleMod

Un mod d'exemple pour Project Zomboid (Build 42), très commenté, conçu pour être
lu, copié et adapté. Il sert de fil rouge au guide de modding fourni dans `docs/`.

## Ce que fait le mod

Une fois activé, fais un clic droit sur un **marteau** (Hammer) dans ton inventaire :

- `FingExampleMod: Do Example Action (0)` ;
- un clic lance une barre de progression d'environ 3 secondes (une *TimedAction*) ;
- quand la barre est pleine, le libellé passe à `(1)` et le personnage dit
  « FingExampleMod : action terminée ! » ;
- `console.txt` reçoit des lignes `[FingExampleMod]`.

Aucune autre partie du jeu n'est modifiée : le mod est sans risque sur n'importe
quelle sauvegarde.

## Essayer

1. Dans Project Zomboid : **Mods** → active **FingExampleMod** → démarre une partie.
2. Prends un marteau dans ton inventaire (ou adapte `FingExampleMod.TARGET_ITEM`
   dans `Contents/mods/FingExampleMod/42/media/lua/shared/FingExampleMod_Shared.lua`).
3. Clic droit sur le marteau, puis sur l'option du mod.
4. En cas de souci, consulte `%USERPROFILE%\Zomboid\console.txt`.

## Télécharger le mod seul

Les versions prêtes à l'emploi sont publiées dans les [Releases](https://github.com/Fingbel/ExampleMod/releases) : l'archive contient le dossier `FingExampleMod` (le mod, `workshop.txt` et `preview.png`), sans la documentation. Décompresse-le dans `%USERPROFILE%\Zomboid\Workshop` puis active le mod dans le jeu.

## Documentation

Le guide complet (du premier mod jusqu'à la publication) se trouve dans `docs/` :

**→ [Commencer le guide](docs/index.md)**

Le mod d'exemple est utilisé tout au long du parcours ; la dernière étape guidée
parcourt son code fichier par fichier.

## Structure

```text
FingExampleMod/
  workshop.txt                 <- fiche de publication Workshop
  preview.png                  <- vignette Steam Workshop
  docs/                        <- guide de modding
  Contents/
    mods/FingExampleMod/42/    <- le mod
      mod.info
      media/
        sandbox-options.txt
        lua/shared/            <- code partagé client/serveur
        lua/client/            <- code joueur (menu, action temporisée)
        lua/server/            <- code serveur
        lua/shared/Translate/  <- traductions JSON (EN, FR)
        ui/                    <- icône du menu
```
