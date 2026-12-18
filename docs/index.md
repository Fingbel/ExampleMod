---
template: home.html
hide:
  - navigation
  - toc
---

Bienvenue ! Ce guide t'apprend à créer un mod Project Zomboid (Build 42). Il est
organisé en trois sections : créer un mod de A à Z, analyser le mod d'exemple, puis
approfondir les notions courantes du modding.

Tout au long du guide, **FingExampleMod** sert de fil rouge. Son code se trouve
dans `Contents/mods/FingExampleMod/42/` : ouvre-le à côté du guide et compare.

Pour essayer tout de suite le mod d'exemple, télécharge la dernière version dans
les [Releases](https://github.com/Fingbel/ExampleMod/releases) et installe-la comme
expliqué dans [Premiers pas](premiers-pas.md).

## 1. Créer un mod

- [Environnement de développement](environnement-dev.md) : installer VS Code, Umbrella et EmmyLua.
- [Premiers pas](premiers-pas.md) : créer un mod minimal et le voir chargé par le jeu.
- [Structure du mod](structure-du-mod.md) : comprendre le rôle de chaque fichier et dossier.
- [Publier](publier.md) : envoyer le mod sur le Steam Workshop.

## 2. Analyser FingExampleMod

- [Visite guidée de FingExampleMod](visite-guidee.md) : parcourir le code de l'exemple fichier par fichier.

## 3. Notions courantes

- [Portées Lua](portees-lua.md) : savoir où placer son code (client, serveur ou shared).
- [Événements](evenements.md) : brancher une fonction sur un événement du jeu.
- [Menus contextuels](menus-contextuels.md) : ajouter une option au clic droit.
- [Actions temporisées](actions-temporisees.md) : lancer une action avec barre de progression.
- [Traductions](traductions.md) : afficher les textes en anglais et en français.
- [Options Sandbox](options-sandbox.md) : rendre le mod configurable par les joueurs.
- [Réseau (multijoueur)](reseau.md) : faire communiquer client et serveur et synchroniser les données.

## Ce que tu sauras faire

À la fin de ta lecture, tu auras un mod fonctionnel avec un menu contextuel, une
action temporisée, des textes traduits et une option Sandbox, tu connaîtras les
bases du réseau client/serveur, et tu sauras le tester puis le publier.

Besoin d'un terme ? Le [glossaire](glossaire.md) rassemble le vocabulaire du
modding.
