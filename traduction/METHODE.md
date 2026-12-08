# Méthode de traduction et de relecture

## Préparer le lot

1. Partir de `main` et créer une branche pour le lot de l'[inventaire](INVENTAIRE.md). Sur GitHub, ouvrir le fichier avec le crayon, effectuer les changements sur cette branche et ouvrir une pull request (PR) en brouillon vers le `main` du fork.
2. Dans la description de la PR, lier les pages anglaises V2 et les passages utilisés dans le SRD ou l'accueil français V1. Utiliser les liens au commit indiqués dans le [plan](PLAN.md), ou préciser le nouveau commit amont si le lot a été actualisé.
3. Aligner les passages par sens, à l'échelle d'un paragraphe, d'une règle ou d'une ligne de tableau. En cas de doute, comparer aussi avec le SRD anglais V1 pour savoir si l'écart vient de la traduction précédente ou d'une évolution des règles.

## Traduire en suivant le texte anglais V2

| Ce que montre la comparaison | Traitement |
|---|---|
| Le passage V1 a le même sens | Reprendre la formulation française existante si elle reste exacte. Appliquer les choix déjà validés du [glossaire](GLOSSAIRE.md). |
| La V2 change une règle, une nuance ou un exemple | Adapter la formulation française au texte V2. Dans la PR, signaler le changement et lier les deux passages. |
| Le passage est nouveau en V2 | Traduire directement depuis l'anglais. Proposer dans le glossaire les termes récurrents qui demandent un choix. |
| Le passage V1 est absent de la V2 | Consigner l'écart dans la PR si la règle ou l'information est importante. Laisser le passage dans son contexte V1. |

Par exemple, la V1 française traduit *in-world elements* par « éléments du monde réel » dans « Fiction avant tout ». Le paragraphe anglais V2 renvoie au monde du jeu. Pour ce passage, reprendre le vocabulaire validé (« Priorité à la fiction ») et rendre *in-world elements* par « éléments du monde du jeu ». [SRD V1 français](https://github.com/lecrapal/lecrapal.github.io/blob/a9c1a5353a7639a5f4baf0966f346566428a5fa2/cairn-srd.md#fiction-avant-tout) · [Guide V2 anglais](https://github.com/yochaigal/cairn/blob/6cec052c5fb7820d4b2b0d697046f837c68f7800/second-edition/players-guide/overview-and-principles.md#fiction-first).

Conserver l'ordre des idées et le degré d'obligation de l'original. Vérifier tout particulièrement les conditions, exceptions, seuils, modificateurs, dés, exemples et entrées de tables. Si le texte anglais est ambigu, relever le passage dans la PR et faire arbitrer le choix avant fusion. Les [décisions](DECISIONS.md) fixent notamment l'adresse au lecteur, la typographie, les unités et les noms de fichiers.

## Relire avant de fusionner

- [ ] **Sources et écarts.** Pages et commits anglais V2 et français V1 renseignés dans la PR. Reprises, ajouts, changements et suppressions importants expliqués avec les liens correspondants.
- [ ] **Fidélité.** Une relecture bilingue a vérifié la totalité du lot, notamment les règles et les nombres. Le relecteur signale les écarts de sens dans les commentaires de la PR.
- [ ] **Français.** Une passe de lecture en français a vérifié la fluidité et la cohérence avec le glossaire. Les termes discutés ont été tranchés et les décisions consignées.
- [ ] **Rendu.** Les liens, ancres, titres de navigation, tableaux et éléments lus par les plugins fonctionnent. Pour une page publiée, construire le site avec `bundle exec jekyll build --baseurl /cairn-fr` depuis la branche de la PR, puis contrôler le HTML généré des pages touchées et des liens affectés. Rapporter la commande, le résultat et les contrôles effectués dans la PR. Pour l'accueil, vérifier les extraits réellement affichés et les crédits. Pour la création de personnage, tester aussi le générateur. Le workflow Pages existant déploie depuis `main` sur push et ne fournit pas de contrôle automatique à l'ouverture d'une PR.
- [ ] **Crédits.** Vérifier les sources reprises et leur attribution sur le site, notamment lorsque le lot réutilise des formulations V1.
- [ ] **Validation.** Le mainteneur valide la PR après résolution des commentaires et des choix ouverts. Après fusion, contrôler le déploiement et les pages publiées.

## Crédits et licence

Créditer Cairn et Yochai Gal, lier le texte anglais source et afficher la licence [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Lors d'une reprise de texte V1, créditer également l'équipe de la première traduction, lier la source française, conserver ses mentions d'attribution existantes et indiquer les adaptations. Distribuer le texte adapté sous la même licence. Vérifier la licence de chaque illustration, police ou ressource tierce avant réemploi.

Présenter le site comme une traduction non officielle de la seconde édition tant que son statut n'a pas été confirmé par l'auteur. Attribuer la première édition française lorsqu'elle sert de référence.

## Description d'une PR

Copier ce bloc dans la description de chaque PR de traduction.

```markdown
## Lot et sources

- Lot et pages :
- Anglais V2 (liens au commit) :
- Français V1 (liens aux passages ou absence de passage correspondant) :

## Changements par rapport à la V1 française

- Formulations reprises :
- Règles ou textes modifiés :
- Ajouts V2 et passages V1 retirés :
- Termes et choix à valider :

## Relecture et vérifications

- Relecture bilingue et corrections :
- Vérification du glossaire :
- Construction Jekyll et contrôle du rendu :
- Crédits et licences :
```
