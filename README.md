# ExampleMod

Un petit mod Project Zomboid (Build 42), très commenté, conçu pour être lu et
réutilisé. Copie-le, renomme-le et adapte-le pour créer ton propre mod.

## Ce que fait le mod

Une fois le mod activé, fais un clic droit sur un **marteau** (Hammer) dans ton
inventaire :

- `ExampleMod: Do Example Action (0)` ;
- un clic lance une barre de progression d'environ 3 secondes (une *TimedAction*) ;
- quand la barre est pleine, le libellé passe à `(1)` et le personnage dit
  « ExampleMod : action terminée ! » ;
- `console.txt` reçoit des lignes `[ExampleMod]`.

Aucune autre partie du jeu n'est modifiée : le mod peut être activé sur n'importe
quelle sauvegarde sans risque.

## Documentation

La documentation complète se trouve dans le dossier `docs/` (site GitHub Pages) :

- [Accueil](docs/index.md)
- [Premiers pas](docs/premiers-pas.md)
- [Structure du mod](docs/structure-du-mod.md)
- [Portées Lua](docs/portees-lua.md)
- [Menus contextuels](docs/menus-contextuels.md)
- [Actions temporisées](docs/actions-temporisees.md)
- [Traductions](docs/traductions.md)
- [Options Sandbox](docs/options-sandbox.md)
- [Environnement de développement (VS Code, Umbrella, EmmyLua)](docs/environnement-dev.md)
- [Publier](docs/publier.md)
- [Glossaire](docs/glossaire.md)

### Site GitHub Pages

Le dossier `docs/` peut être publié tel quel avec GitHub Pages :

1. **Settings → Pages**
2. **Deploy from a branch**
3. branche `main`, dossier `/docs`

Le site est alors servi à `https://<utilisateur>.github.io/<depot>/`.

## Démarrage rapide

```text
ExampleMod/                          <- copie de travail locale (%USERPROFILE%\Zomboid\Workshop\ExampleMod)
  workshop.txt                       <- fiche de publication Workshop
  preview.png                        <- vignette Steam Workshop
  docs/                              <- documentation (site GitHub Pages)
  Contents/
    mods/ExampleMod/42/              <- le mod
      mod.info
      media/
        lua/shared/                  <- Lua chargé côté client ET serveur
        lua/client/                  <- Lua chargé côté joueur
        lua/client/TimedActions/     <- actions temporisées
        lua/server/                  <- Lua chargé côté serveur
        ui/                          <- images d'interface
```

- **Tester :** le jeu lit directement la copie de travail ; active **ExampleMod**
  dans le menu Mods et démarre une partie. Les logs sont dans
  `%USERPROFILE%\Zomboid\console.txt`.
- **Personnaliser :** renomme le dossier de travail, `Contents/mods/ExampleMod`,
  `id` et `name` dans `mod.info`, puis adapte `ExampleMod.TARGET_ITEM` dans
  `ExampleMod_Shared.lua`.
- **Publier :** voir [docs/publier.md](docs/publier.md).
