# Inventaire phonétique

Documentation de base des trois fontes : quelles unités sont annotées, quel son
elles visent, et ce qui reste volontairement dehors. Chaque section reproduit
l'inventaire du dépôt de la langue — le `README.md` du submodule reste la
source de vérité si les deux divergent.

- [FR — Lig-FR](#fr--lig-fr) : 28 graphèmes → 14 phonèmes
- [EN — Lig-EN](#en--lig-en) : 28 suites → une vingtaine de phonèmes
- [ZH — Lig-ZH](#zh--lig-zh) : 2 632 caractères → 2 848 codes de lecture
- [Divergences assumées](#divergences-assumées)

## FR — Lig-FR

Le français écrit un même son avec plusieurs lettres : `/f/` s'écrit `f` ou
`ph` ; `/o/` s'écrit `o`, `au` ou `eau` ; `/ɑ̃/` s'écrit `an`, `am`, `en` ou
`em`. La fonte prend le principe au mot — **un symbole, un son** — et soude les
28 graphèmes suivants.

| Graphème | Son (API) | Exemple | Remarque |
|---|---|---|---|
| `ph` | /f/ | phare | |
| `ch` | /ʃ/ | chat | sauf `ch` dur (*chrétien*, *chœur*) |
| `gn` | /ɲ/ | montagne | sauf `g`+`n` en hiatus (*stagner*) |
| `qu` | /k/ | quatre | |
| `eau` | /o/ | beau | |
| `au` | /o/ | aussi | |
| `ai` | /ɛ/ | maison | |
| `ei` | /ɛ/ | neige | |
| `et` | /e/ | et | fin de mot, `t` muet (*jouet*) |
| `ez` | /e/ | nez | fin de mot, `z` muet (*chantez*) |
| `es` | /ɛ/ | les | monosyllabes *les*, *des*, *mes*, *ses*, *ces*, *tes* ; pas dans *tables* |
| `eu` | /ø/ | deux | |
| `œu` | /ø/ | cœur | |
| `ou` | /u/ | loup | |
| `oi` | /wa/ | roi | |
| `an` | /ɑ̃/ | grand | pas devant voyelle ni `n`/`m` |
| `am` | /ɑ̃/ | champ | devant `p` ou `b` |
| `en` | /ɑ̃/ | enfant | pas devant voyelle ni `n`/`m` |
| `em` | /ɑ̃/ | temps | devant `p` ou `b` |
| `in` | /ɛ̃/ | vin | pas devant voyelle |
| `im` | /ɛ̃/ | important | devant `p` ou `b` |
| `ain` | /ɛ̃/ | pain | |
| `ein` | /ɛ̃/ | plein | |
| `aim` | /ɛ̃/ | faim | |
| `on` | /ɔ̃/ | bon | pas devant voyelle ni `n`/`m` |
| `om` | /ɔ̃/ | ombre | devant `p` ou `b` |
| `un` | /œ̃/ | brun | pas devant voyelle |
| `um` | /œ̃/ | parfum | |

`et` et `ez` sont **contextuels** : ils ne se forment qu'en fin de mot, devant
une espace ou une ponctuation. Exceptions assumées : `net` et `sept` (le `t` se
prononce), `gaz` (le `z` se prononce).

**Trois réalisations.** *Lig-FR* soude les lettres (hampes superposées,
contours fusionnés) ; *Lig-FR Pile* les empile verticalement à 62 %, deux
lettres suivant la ligne du haut ; *Lig-FR Superposé* place la transcription
API au-dessus des lettres, restées côte à côte.

## EN — Lig-EN

L'orthographe anglaise est réputée irrégulière. Le tableau est une
**approximation guidée par le son** : `ea` de *read* et *bread*, `ou` de *out*
et *you*, ou `ough` ne notent pas un son unique, et la fonte ne prétend pas en
décider. La ligature est **orthographique** — elle groupe les lettres, elle ne
transcrit pas le phonème.

| Suite | Son (API) | Exemple | Remarque |
|---|---|---|---|
| `th` | /θ/, /ð/ | think | deux valeurs, un seul glyphe |
| `sh` | /ʃ/ | ship | |
| `ch` | /tʃ/ | church | |
| `ph` | /f/ | phone | |
| `wh` | /w/ | when | |
| `ck` | /k/ | back | |
| `ng` | /ŋ/ | sing | |
| `qu` | /kw/ | queen | |
| `ea` | /iː/ | read | nombreuses exceptions |
| `ee` | /iː/ | see | |
| `oo` | /uː/ | moon | |
| `ou` | /aʊ/ | out | |
| `ow` | /aʊ/ | cow | |
| `oi` | /ɔɪ/ | coin | |
| `oy` | /ɔɪ/ | boy | |
| `ai` | /eɪ/ | rain | |
| `ay` | /eɪ/ | day | |
| `oa` | /oʊ/ | boat | |
| `au` | /ɔː/ | autumn | |
| `aw` | /ɔː/ | saw | |
| `ew` | /juː/ | new | |
| `ie` | /iː/ | field | |
| `igh` | /aɪ/ | night | |
| `tch` | /tʃ/ | catch | |
| `dge` | /dʒ/ | bridge | |
| `tion` | /ʃən/ | nation | |
| `sion` | /ʒən/ | vision | |
| `ture` | /tʃər/ | nature | |

**Couche historique (`ss09`).** Une seconde fonction rend les lettres que la
typographie limitée a effacées : thorn **þ** pour `th`, yogh **ȝ** pour `gh`,
wynn **ƿ** pour `w`, et le s long **ſ** pour un `s` non final. Voir
[`docs/historical.md`](https://github.com/stephanedenis/lig-en/blob/main/docs/historical.md)
dans le dépôt Lig-EN.

## ZH — Lig-ZH

Le chinois n'a pas de graphème à souder : chaque caractère porte déjà un sens.
Lig-ZH annote donc le **caractère** et non la lettre. La lecture s'écrit
`pinyin + ton + lettre`, par exemple **`shi4a`** :

| Partie | Rôle | Exemple |
|---|---|---|
| pinyin | la syllabe, sans marque de ton | `shi` |
| ton | un chiffre de 1 à 5 (5 = ton neutre) | `4` |
| lettre | l'indice d'homophone dans le même pinyin et le même ton | `a` |

Le pinyin et le ton seuls laissent `是`, `事`, `市`, `试` et une douzaine
d'autres en `shi4` ; la lettre donne à chacun un code unique et lisible — `shi4a`
pour 是, `shi4b` pour 事, `shi4c` pour 市.

| Couverture | Valeur |
|---|---|
| Mots | 5 000 (HSK 1–6, liste 2010) |
| Caractères | 2 632 caractères simplifiés |
| Codes de lecture | 2 848 |
| Groupes d'homophones | 1 133 |
| Groupe le plus large | 19 (`shi4`) |
| Mots à polyphonie | 368 |
| Substitutions de polyphonie | 382 |
| Suffixes d'erhua | 9 |
| Glyphes annotés | 5 540 |

Hors des 5 000 mots, un caractère polyphonique affiche sa **lecture par
défaut**, la plus fréquente du lexique. C'est pourquoi la fonte est une aide,
pas un oracle : 行 seul vaut *xíng* ; 银行 vaut *háng* parce que le mot est
connu. Un caractère hors des 2 632 tombe sur la fonte système, sans pinyin.

**Le sens, au-dessus.** Deux familles ajoutent la signification au-dessus du
caractère, le pinyin restant dessous : **Lig-ZH FR** en français (*être*,
*marcher*, *argent*) et **Lig-ZH EN** en anglais (*be*, *walk*, *silver*). Le
sens suit la lecture — 行 seul vaut *marcher*, mais 银行 bascule sur *rang* par
la même règle `calt` — et vient d'un dictionnaire : un seul sens par lecture,
le premier de CC-CEDICT pour l'anglais et de CFDICT pour le français, les
particules et les mauvais choix corrigés à la main (voir
`lig-zh/data/glosses.tsv`).

## Divergences assumées

| | FR | EN | ZH |
|---|---|---|---|
| **Ce qui est lié** | le graphème | la suite de lettres | le caractère |
| **Ce que le glyphe ajoute** | une soudure des lettres | une soudure des lettres | une transcription sous la ligne de base |
| **Rapport au son** | transcription visée (14 phonèmes) | approximation orthographique | lecture lexicale, pinyin et non API |
| **Le texte change ?** | non | non | non (copie, recherche, lecture identiques) |
| **Hors couverture** | exceptions listées | irrégularités de l'anglais écrit | caractères hors HSK 1–6 |
| **Ce que la fonte peut ajouter** | la transcription API (Superposé) | les lettres historiques (`ss09`) | le sens en français ou en anglais (familles FR/EN) |

Le point commun des trois fontes tient en une phrase : **la fonte change le
rendu, jamais le texte.** C'est ce contrat qui permet de les composer ensemble,
par exemple avec `:lang()` :

```css
:lang(fr) { font-family: "Lig-FR", system-ui, sans-serif; }
:lang(en) { font-family: "Lig-EN", system-ui, sans-serif; }
:lang(zh) { font-family: "Lig-ZH", system-ui, sans-serif; }
```
