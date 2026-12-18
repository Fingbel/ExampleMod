# FingExampleMod

Un mod d'exemple pour Project Zomboid (Build 42), très commenté, conçu pour être
lu, copié et adapté. Il sert de fil rouge au [guide de modding](https://fingbel.github.io/ExampleMod/).

## Ce que fait le mod

Une fois activé, fais un clic droit sur un **marteau** (Hammer) dans ton inventaire :

- `FingExampleMod: Do Example Action (0)` ;
- un clic lance une barre de progression d'environ 3 secondes (une *TimedAction*) ;
- quand la barre est pleine, le libellé passe à `(1)` et le personnage dit
  « FingExampleMod : action terminée ! » ;
- `console.txt` reçoit des lignes `[FingExampleMod]`.

Aucune autre partie du jeu n'est modifiée : le mod est sans risque sur n'importe
quelle sauvegarde.

## Télécharger le mod

Les versions prêtes à l'emploi sont publiées dans les
[Releases](https://github.com/Fingbel/ExampleMod/releases).

1. Ouvre la page [Releases](https://github.com/Fingbel/ExampleMod/releases) et
télécharge le dernier fichier `FingExampleMod-<version>.zip`.
2. Décompresse l'archive dans `%USERPROFILE%\Zomboid\Workshop` (par exemple
   `C:\Users\<TonNom>\Zomboid\Workshop`). Tu dois obtenir un dossier
   `FingExampleMod` contenant `Contents\mods\FingExampleMod\42\`, `workshop.txt` et
   `preview.png`.
3. Lance Project Zomboid, va dans **Mods**, active **FingExampleMod** puis démarre
une partie.

L'archive contient le mod seul, sans la documentation.

## Essayer

1. Prends un marteau dans ton inventaire (ou adapte `FingExampleMod.TARGET_ITEM`
dans `Contents/mods/FingExampleMod/42/media/lua/shared/FingExampleMod_Shared.lua`).
2. Clic droit sur le marteau, puis sur l'option du mod.
3. En cas de souci, consulte `%USERPROFILE%\Zomboid\console.txt`.

## Documentation

Le guide complet est publié en ligne :
**→ [fingbel.github.io/ExampleMod](https://fingbel.github.io/ExampleMod/)**

Il est organisé en trois sections.

### 1. Créer un mod

- [Environnement de développement](https://fingbel.github.io/ExampleMod/environnement-dev/) : installer VS Code, Umbrella et EmmyLua.
- [Premiers pas](https://fingbel.github.io/ExampleMod/premiers-pas/) : créer un mod minimal et le voir chargé par le jeu.
- [Structure du mod](https://fingbel.github.io/ExampleMod/structure-du-mod/) : comprendre le rôle de chaque fichier et dossier.
- [Publier](https://fingbel.github.io/ExampleMod/publier/) : envoyer le mod sur le Steam Workshop.

### 2. Analyser FingExampleMod

- [Visite guidée de FingExampleMod](https://fingbel.github.io/ExampleMod/visite-guidee/) : parcourir le code de l'exemple fichier par fichier.

### 3. Notions courantes

- [Portées Lua](https://fingbel.github.io/ExampleMod/portees-lua/) : savoir où placer son code (client, serveur ou shared).
- [Événements](https://fingbel.github.io/ExampleMod/evenements/) : brancher une fonction sur un événement du jeu.
- [Menus contextuels](https://fingbel.github.io/ExampleMod/menus-contextuels/) : ajouter une option au clic droit.
- [Actions temporisées](https://fingbel.github.io/ExampleMod/actions-temporisees/) : lancer une action avec barre de progression.
- [Traductions](https://fingbel.github.io/ExampleMod/traductions/) : afficher les textes en anglais et en français.
- [Options Sandbox](https://fingbel.github.io/ExampleMod/options-sandbox/) : rendre le mod configurable par les joueurs.
- [Réseau (multijoueur)](https://fingbel.github.io/ExampleMod/reseau/) : faire communiquer client et serveur et synchroniser les données.
- [Glossaire](https://fingbel.github.io/ExampleMod/glossaire/) : le vocabulaire du modding.

## Structure

```text
FingExampleMod/
  workshop.txt                 <- fiche de publication Workshop
  preview.png                  <- vignette Steam Workshop
  docs/                        <- sources du guide de modding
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
