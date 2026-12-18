---
template: home.html
hide:
  - navigation
  - toc
---

Bienvenue ! Ce guide t'apprend à créer un mod Project Zomboid (Build 42) pas à pas.
Les pages forment un parcours : lis-les dans l'ordre, puis utilise le lien
**Suivant** en bas de page pour passer à l'étape suivante.

Tout au long du parcours, **FingExampleMod** sert de fil rouge. Son code se trouve
dans `Contents/mods/FingExampleMod/42/` : ouvre-le à côté du guide et compare.

## Le parcours

### 1. Démarrer

- **Étape 1** — [Premiers pas](premiers-pas.md) : créer un mod minimal et le voir chargé par le jeu.
- **Étape 2** — [Structure du mod](structure-du-mod.md) : comprendre le rôle de chaque fichier et dossier.

### 2. Construire le mod

- **Étape 3** — [Portées Lua](portees-lua.md) : savoir où placer son code (client, serveur ou shared).
- **Étape 4** — [Menus contextuels](menus-contextuels.md) : ajouter une option au clic droit.
- **Étape 5** — [Actions temporisées](actions-temporisees.md) : lancer une action avec barre de progression.
- **Étape 6** — [Traductions](traductions.md) : afficher les textes en anglais et en français.
- **Étape 7** — [Options Sandbox](options-sandbox.md) : rendre le mod configurable par les joueurs.
- **Étape 8** — [Réseau (multijoueur)](reseau.md) : faire communiquer client et serveur et synchroniser les données.

### 3. Lire l'exemple complet

- **Étape 9** — [Visite guidée de FingExampleMod](visite-guidee.md) : parcourir le code de l'exemple fichier par fichier.

### 4. Outils et publication

- **Étape 10** — [Environnement de développement](environnement-dev.md) : installer VS Code, Umbrella et EmmyLua.
- **Étape 11** — [Publier](publier.md) : envoyer le mod sur le Steam Workshop.

## Ce que tu sauras faire

À la fin du parcours, tu auras un mod fonctionnel avec un menu contextuel, une
action temporisée, des textes traduits et une option Sandbox, tu connaîtras les
bases du réseau client/serveur, et tu sauras le tester puis le publier.

Besoin d'un terme ? Le [glossaire](glossaire.md) rassemble le vocabulaire du
modding.
