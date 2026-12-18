# FingExampleMod

Un petit mod Project Zomboid (Build 42), très commenté, conçu pour être lu et
réutilisé. Copie-le, renomme-le et adapte-le pour créer ton propre mod.

## Ce que fait le mod

Une fois le mod activé, fais un clic droit sur un **marteau** (Hammer) dans ton
inventaire :

- `FingExampleMod: Do Example Action (0)` ;
- un clic lance une barre de progression d'environ 3 secondes (une *TimedAction*) ;
- quand la barre est pleine, le libellé passe à `(1)` et le personnage dit
  « FingExampleMod : action terminée ! » ;
- `console.txt` reçoit des lignes `[FingExampleMod]`.

Aucune autre partie du jeu n'est modifiée : le mod peut être activé sur n'importe
quelle sauvegarde sans risque.

## Documentation

La documentation complète se trouve dans le dossier `docs/` :

- [Accueil](docs/index.md)
- [Premiers pas](docs/premiers-pas.md)
- [Structure du mod](docs/structure-du-mod.md)
- [Portées Lua](docs/portees-lua.md)
- [Menus contextuels](docs/menus-contextuels.md)
- [Actions temporisées](docs/actions-temporisees.md)
- [Traductions](docs/traductions.md)
- [Options Sandbox](docs/options-sandbox.md)
- [Visite guidée de FingExampleMod](docs/visite-guidee.md)
- [Environnement de développement (VS Code, Umbrella, EmmyLua)](docs/environnement-dev.md)
- [Publier](docs/publier.md)
- [Glossaire](docs/glossaire.md)

## Démarrage rapide

```text
FingExampleMod/                          <- copie de travail locale (%USERPROFILE%\Zomboid\Workshop\FingExampleMod)
  workshop.txt                       <- fiche de publication Workshop
  preview.png                        <- vignette Steam Workshop
  docs/                              <- documentation
  Contents/
    mods/FingExampleMod/42/              <- le mod
      mod.info
      media/
        lua/shared/                  <- Lua chargé côté client ET serveur
        lua/client/                  <- Lua chargé côté joueur
        lua/client/TimedActions/     <- actions temporisées
        lua/server/                  <- Lua chargé côté serveur
        ui/                          <- images d'interface
```

- **Tester :** le jeu lit directement la copie de travail ; active **FingExampleMod**
  dans le menu Mods et démarre une partie. Les logs sont dans
  `%USERPROFILE%\Zomboid\console.txt`.
- **Personnaliser :** renomme le dossier de travail, `Contents/mods/FingExampleMod`,
  `id` et `name` dans `mod.info`, puis adapte `FingExampleMod.TARGET_ITEM` dans
  `FingExampleMod_Shared.lua`.
- **Publier :** voir [docs/publier.md](docs/publier.md).
