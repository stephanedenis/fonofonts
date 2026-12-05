# Fonofonts

**Une police, un son — trois langues, un seul dépôt.**

Les fontes **Lig** rendent visible le lien entre l'écriture et le son sans
jamais toucher au texte : on copie, on cherche, on lit comme avant. Chaque
langue garde son dépôt de travail ; **Fonofonts** les réunit ici en submodules
et tient la documentation de base de la famille — l'inventaire des unités
phonétiques de chaque fonte, ce qu'elle annote, ce qu'elle couvre et ce qu'elle
laisse volontairement de côté.

| | **FR — [Lig-FR](https://github.com/stephanedenis/lig-fr)** | **EN — [Lig-EN](https://github.com/stephanedenis/lig-en)** | **ZH — [Lig-ZH](https://github.com/stephanedenis/lig-zh)** |
|---|---|---|---|
| **Accroche** | *Un symbole, un son.* | *One symbol, one sound.* | *Read Chinese, with its sound.* |
| **Principe** | Vingt-huit graphèmes qui notent un son simple sont soudés en un glyphe unique par la fonction `liga`. Les lettres restent reconnaissables : la graphie se resserre, le texte ne change pas. | Même principe pour l'anglais : vingt-huit suites de lettres fusionnées en un glyphe par `liga`. Une seconde couche, `ss09`, rend aussi les lettres historiques effacées par la typographie. | Chaque caractère couvert est remplacé par un glyphe composite : le caractère, puis un code **pinyin + chiffre de ton + lettre d'homophone** sous la ligne de base. |
| **Unité annotée** | graphème → phonème | graphème → phonème | caractère → lecture |
| **Inventaire** | 28 graphèmes pour 14 phonèmes : `/f ʃ ɲ k o ɛ e ø u wa ɑ̃ ɛ̃ ɔ̃ œ̃/` | 28 suites pour une vingtaine de phonèmes : `/θ ð ʃ tʃ f w k ŋ kw iː uː aʊ ɔɪ eɪ oʊ ɔː juː aɪ ʒ/` | 2 632 caractères, 2 848 codes de lecture, 1 133 groupes d'homophones (le plus grand : 19 membres, `shi4`) |
| **Couches OpenType** | `liga`, plus `clig` et `calt` pour les règles contextuelles | `liga` et `ss09` (couche historique : þ, ȝ, ƿ, ſ) | `liga` et `calt` (382 substitutions de polyphonie sur 368 mots) |
| **Fichiers livrés** | 3 fontes : **Lig-FR** (soudée), **Lig-FR Pile** (empilée), **Lig-FR Superposé** (transcription API au-dessus des lettres) | 1 fonte : **Lig-EN** | 2 fontes : **Lig-ZH** (annotée), **Lig-ZH Plain** (sans annotation) |
| **Couverture** | 28 ligatures ; exceptions assumées : `ch` dur (*chrétien*), `gn` en hiatus (*stagner*), `et`/`ez`/`es` contextuels (*jouet*, *chantez*, *les*) | 28 ligatures ; l'anglais reste irrégulier (`ea` de *read*/*bread*, `ou` de *out*/*you*) : la ligature est orthographique, pas une transcription | HSK 1–6 : 5 000 mots, 5 540 glyphes annotés ; hors liste, seule la lecture par défaut du caractère s'affiche |
| **Démo** | <https://stephanedenis.github.io/lig-fr/> | <https://stephanedenis.github.io/lig-en/> | <https://stephanedenis.github.io/lig-zh/> |
| **Tests navigateur** | <https://stephanedenis.github.io/lig-fr/test.html> | <https://stephanedenis.github.io/lig-en/test.html> | <https://stephanedenis.github.io/lig-zh/test.html> |
| **Licences** | code MIT · fonte OFL 1.1 (dérivée d'Inter) | code MIT · fonte OFL 1.1 (dérivée d'Inter) | code MIT · données CC BY-SA 4.0 · fonte OFL 1.1 (dérivée de Noto Sans SC) |
| **Version** | 0.10 | 0.2 | 0.1.1 |
| **Doc de référence** | [README](lig-fr/README.md) · [phonologie](lig-fr/docs/phonologie.md) | [README](lig-en/README.md) · [couche historique](lig-en/docs/historical.md) | [README](lig-zh/README.md) · [NOTICE](lig-zh/NOTICE.md) |

## L'inventaire complet

Le tableau ci-dessus résume ; [`docs/inventaire.md`](docs/inventaire.md) donne
les vingt-huit graphèmes du français, les vingt-huit suites de l'anglais, le
schéma de lecture du chinois et les divergences assumées entre les trois
fontes.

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

`make status` résume l'état des trois submodules, `make update` les met à jour
sans changer les épingles.

## Structure

```
fonofonts/
├── README.md          ce tableau de correspondance
├── docs/
│   └── inventaire.md  inventaire phonétique détaillé (fr / en / zh)
├── lig-fr/            submodule — 3 fontes, 28 graphèmes
├── lig-en/            submodule — 1 fonte, 28 suites + couche historique
├── lig-zh/            submodule — 2 fontes, 2 632 caractères annotés
├── Makefile           init / update / status
└── LICENSE            MIT (le code de ce dépôt)
```

Chaque submodule contient son propre `dist/`, ses démos GitHub Pages, ses tests
et son `README.md` : la source de vérité reste le dépôt de la langue. Ce dépôt-ci
n'en retient que le contrat commun.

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
