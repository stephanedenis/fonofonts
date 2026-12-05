# Fonofonts

**Une fonte, un son — trois langues, un seul dépôt.**

[![build Lig-FR](https://github.com/stephanedenis/lig-fr/actions/workflows/build.yml/badge.svg)](https://github.com/stephanedenis/lig-fr/actions/workflows/build.yml)
[![build Lig-EN](https://github.com/stephanedenis/lig-en/actions/workflows/build.yml/badge.svg)](https://github.com/stephanedenis/lig-en/actions/workflows/build.yml)
[![build Lig-ZH](https://github.com/stephanedenis/lig-zh/actions/workflows/build.yml/badge.svg)](https://github.com/stephanedenis/lig-zh/actions/workflows/build.yml)
[![docs](https://img.shields.io/badge/docs-fr%20%7C%20en%20%7C%20zh-8f3125)](docs/inventaire.md)
[![site](https://img.shields.io/badge/site-fonofonts.github.io-1f4d6b)](https://stephanedenis.github.io/fonofonts/)

Les fontes **Lig** rendent visible le lien entre l'écriture et le son sans
jamais toucher au texte : on copie, on cherche, on lit comme avant. Chaque
langue garde son dépôt de travail ; **Fonofonts** les réunit ici en submodules
et tient la documentation de base de la famille — l'inventaire des unités
phonétiques de chaque fonte, ce qu'elle annote, ce qu'elle couvre et ce qu'elle
laisse volontairement de côté.

Le nom dit le programme : *fono-* (le son) et *fonts* (les fontes).

| [**FR — Lig-FR**](https://github.com/stephanedenis/lig-fr) | [**EN — Lig-EN**](https://github.com/stephanedenis/lig-en) | [**ZH — Lig-ZH**](https://github.com/stephanedenis/lig-zh) |
|---|---|---|
| *Un symbole, un son.* Trois fontes : les vingt-huit graphèmes qui notent un son simple sont soudés en un glyphe unique, et la fonte Superposé ajoute la transcription API au-dessus des lettres. | *One symbol, one sound.* Une fonte : vingt-huit suites de lettres fusionnées en un glyphe, plus une couche de lettres historiques que la typographie limitée avait effacées. | *Read Chinese, with its sound.* Deux fontes : chaque caractère couvert reçoit, sous la ligne de base, son pinyin, son ton et sa lettre d'homophone. |
| **Principe.** `liga` soude les graphèmes ; `clig` et `calt` tranchent les cas contextuels. Les lettres restent reconnaissables : la graphie se resserre, le texte ne change pas. | **Principe.** `liga` fusionne les suites de lettres ; `ss09` rend en plus þ, ȝ, ƿ, ſ. La ligature est orthographique : elle groupe les lettres, elle ne transcrit pas le phonème. | **Principe.** `liga` compose le caractère et son annotation ; `calt` choisit la lecture du mot quand elle diffère de celle du caractère isolé. |
| **Inventaire.** 28 graphèmes pour 14 phonèmes — `/f ʃ ɲ k o ɛ e ø u wa ɑ̃ ɛ̃ ɔ̃ œ̃/`. | **Inventaire.** 28 suites pour une vingtaine de phonèmes — `/θ ð ʃ tʃ dʒ f w k ŋ kw iː uː aʊ ɔɪ eɪ oʊ ɔː juː aɪ ʒ/`. | **Inventaire.** 2 632 caractères, 2 848 codes de lecture, 1 133 groupes d'homophones ; le plus large, `shi4`, compte 19 membres. |
| **Couverture.** 28 ligatures, exceptions assumées : `ch` dur (*chrétien*), `gn` en hiatus (*stagner*), `et`/`ez`/`es` contextuels (*jouet*, *chantez*, *les*). | **Couverture.** 28 ligatures ; l'anglais reste irrégulier (`ea` de *read* et *bread*, `ou` de *out* et *you*) : la fonte ne tranche pas. | **Couverture.** HSK 1–6 : 5 000 mots, 5 540 glyphes annotés ; hors liste, seule la lecture par défaut du caractère s'affiche. |
| **Fichiers.** Trois fontes : Lig-FR (soudée), Lig-FR Pile (empilée), Lig-FR Superposé (transcription API par-dessus). | **Fichiers.** Une fonte : Lig-EN. | **Fichiers.** Deux fontes : Lig-ZH (annotée) et Lig-ZH Plain (sans annotation). |
| **Démo.** <https://stephanedenis.github.io/lig-fr/> · [tests navigateur](https://stephanedenis.github.io/lig-fr/test.html) | **Démo.** <https://stephanedenis.github.io/lig-en/> · [tests navigateur](https://stephanedenis.github.io/lig-en/test.html) | **Démo.** <https://stephanedenis.github.io/lig-zh/> · [tests navigateur](https://stephanedenis.github.io/lig-zh/test.html) |
| **Licences.** Code MIT · fonte OFL 1.1, dérivée d'Inter. | **Licences.** Code MIT · fonte OFL 1.1, dérivée d'Inter. | **Licences.** Code MIT · données CC BY-SA 4.0 · fonte OFL 1.1, dérivée de Noto Sans SC. |
| **État.** Version 0.10 · [doc](https://github.com/stephanedenis/lig-fr/blob/main/README.md) · [phonologie](https://github.com/stephanedenis/lig-fr/blob/main/docs/phonologie.md) | **État.** Version 0.2 · [doc](https://github.com/stephanedenis/lig-en/blob/main/README.md) · [couche historique](https://github.com/stephanedenis/lig-en/blob/main/docs/historical.md) | **État.** Version 0.1.1 · [doc](https://github.com/stephanedenis/lig-zh/blob/main/README.md) · [NOTICE](https://github.com/stephanedenis/lig-zh/blob/main/NOTICE.md) |

## L'inventaire complet

Le tableau ci-dessus résume ; [`docs/inventaire.md`](docs/inventaire.md) donne
les vingt-huit graphèmes du français, les vingt-huit suites de l'anglais, le
schéma de lecture du chinois et les divergences assumées entre les trois
fontes.

## Le site

Le site de la famille est à <https://stephanedenis.github.io/fonofonts/>. Il
renvoie aux trois sites enfants — <https://stephanedenis.github.io/lig-fr/>,
<https://stephanedenis.github.io/lig-en/>, <https://stephanedenis.github.io/lig-zh/> —
et chacun d'eux ramène ici par son pied de page. Le site reprend le tableau
fr | en | zh ci-dessus, avec les mêmes chiffres.

## Cloner

Les trois fontes sont des **submodules** épinglés à un commit précis. Un clone
récursif suffit :

```bash
git clone --recurse-submodules https://github.com/stephanedenis/fonofonts.git
```

Dépôt déjà cloné, ou submodules vides :

```bash
git submodule update --init --recursive
```

Faire avancer les épingles vers la tête des dépôts amont :

```bash
git submodule update --remote --merge
git add lig-fr lig-en lig-zh && git commit -m "Submodules — avance des trois fontes"
```

`make status` résume l'état des trois submodules, `make init` réaligne leur
contenu sur les épingles, `make remote` les avance vers la tête de l'amont.

## Structure

```
fonofonts/
├── README.md          le tableau fr | en | zh
├── index.html         le site de la famille (GitHub Pages)
├── docs/
│   └── inventaire.md  inventaire phonétique détaillé (fr / en / zh)
├── lig-fr/            submodule — 3 fontes, 28 graphèmes
├── lig-en/            submodule — 1 fonte, 28 suites + couche historique
├── lig-zh/            submodule — 2 fontes, 2 632 caractères annotés
├── Makefile           init / pull / status / remote
└── LICENSE            MIT (le code de ce dépôt)
```

Chaque submodule contient son propre `dist/`, ses démos GitHub Pages, ses tests
et son `README.md` : la source de vérité reste le dépôt de la langue. Ce dépôt-ci
n'en retient que le contrat commun.

## Ajouter une langue

Le contrat est le même pour toute nouvelle langue : un dépôt `lig-xx`, une
fonte qui ne change que le rendu, et une colonne de plus dans le tableau.

```bash
git submodule add https://github.com/stephanedenis/lig-xx.git lig-xx
git commit -m "Submodules — lig-xx rejoint la famille"
```

Reste à remplir sa colonne ici (principe, inventaire, couverture, licences) et
sa section dans [`docs/inventaire.md`](docs/inventaire.md).

## Parti pris

Deux lectures s'affrontent, et le projet ne tranche pas : certains verront
l'**hérésie** de toucher aux lettres, souder ce que l'orthographe sépare,
remplacer des suites par des symboles ; d'autres y verront le **pragmatisme**
d'un son, un signe, moins d'ambiguïté à la lecture. Les fontes sont libres : si
la proposition ne convient pas, les fichiers sont là, et les variantes sont les
bienvenues.

## Contribuer

Les corrections, les graphèmes manquants et les variantes se discutent dans le
dépôt de la langue concernée — [Lig-FR](https://github.com/stephanedenis/lig-fr/issues),
[Lig-EN](https://github.com/stephanedenis/lig-en/issues),
[Lig-ZH](https://github.com/stephanedenis/lig-zh/issues). Ce dépôt ne reçoit
que la documentation transversale et la mise à jour des épingles.

## Licences

- Le contenu de ce dépôt (README, inventaire) : **MIT** — voir [`LICENSE`](LICENSE).
- Les fontes : **SIL OFL 1.1**, dans chaque submodule (`OFL.txt`).
- Les données chinoises HSK : **CC BY-SA 4.0** (voir `lig-zh/NOTICE.md`).
