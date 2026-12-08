# Inventaire des fichiers à traduire

Voir le [plan du projet](PLAN.md) pour les sources et l'ordre de travail, et la [méthode](METHODE.md) pour préparer et relire chaque lot.

Source : `yochaigal/cairn`, commit `6cec052` (3 décembre 2026). Comptes de mots bruts (`wc -w`, front matter et syntaxe Markdown inclus), donc approximatifs.

Périmètre retenu : **seconde édition** uniquement. La première édition a déjà un site français (la page `localization/first-edition/french.md` redirige vers fr.cairnrpg.com) ; aucune traduction française de la seconde édition n'est listée dans `localization/second-edition/`.

## Priorité 1 : règles (Guide du joueur)

Un lot = une PR. Ordre proposé : du plus fondamental au plus dépendant.

| Lot | Fichier | Mots | Contenu |
|---|---|---:|---|
| 1 | `second-edition/players-guide.md` | 57 | Page d'index du guide |
| 1 | `second-edition/players-guide/overview-and-principles.md` | 971 | Présentation, principes joueurs et Gardien |
| 2 | `second-edition/players-guide/core-rules.md` | 2 183 | Caractéristiques, sauvegardes, combat, cicatrices, magie |
| 3 | `second-edition/players-guide/character-creation.md` | 2 596 | Création de personnage, traits, liens, présages |
| 4 | `second-edition/players-guide/marketplace.md` | 682 | Équipement et prix |
| 5 | `second-edition/players-guide/procedures.md` (§ Dungeon Exploration) | ~960 | Exploration de donjon |
| 6 | `second-edition/players-guide/procedures.md` (§ Wilderness Exploration) | ~1 450 | Exploration en nature sauvage, météo |
| 7 | `second-edition/players-guide/procedures.md` (§ Downtime) | ~1 150 | Intermède, jalons, actions d'intermède |
| 8 | `second-edition/players-guide/vald.md` | 699 | Cadre : Vald, le Bois, les Racines |
| | **Total priorité 1** | **~10 200** | |

`procedures.md` (3 562 mots) est coupé en trois PR, une par grande section, pour rester relisible.

## Priorité 2 : règles du Gardien (plus tard)

Chapitres de règles du Guide du Gardien : `wardens-guide.md` (187), `saves.md` (2 358), `combat.md` (1 512), `detachments.md` (855), `growth.md` (2 971), `variable-difficulty.md` (3 155), `dungeon-exploration.md` (1 331), `wilderness-exploration.md` (408), `pointcrawls.md` (469), `knowledge-and-perception.md` (920), `bonds-and-omens.md` (295), `creating-backgrounds.md` (482), `creating-monsters.md` (2 521). Environ 17 500 mots.

## Hors périmètre pour l'instant (contenu, à décider)

- 20 historiques dans `second-edition/backgrounds/` (~9 800 mots) : nécessaires pour jouer, mais ce sont des tables de contenu plutôt que des règles.
- Guide du Gardien, contenu : `bestiary.md` (4 889), `spellbooks.md` (2 908), `reliquary.md` (1 782), `dungeon-seeds.md`, `forest-seeds.md`, `setting-seeds.md` (~17 200 au total), `naming-procedures.md`, `npc-tables.md`, `vald.md` (4 200), `bibliography.md`, `about-the-example-party.md`.
- Pages annexes : `second-edition.md`, `game-files.md`, `print-copies.md`, `tools/`.
- Reste du site (aventures, hacks, ressources, tiers, boutique…) : selon licences.
- Interface : textes de `_config.yml` (`back_to_top_text`, format de date), `_includes/`, `_layouts/`, `404.html`. À traiter dans une PR technique dédiée.

## Dépendances à surveiller

- Les liens internes pointent vers des ancres générées depuis les titres (ex. `/second-edition/players-guide/marketplace#hirelings-per-day`, `#scars-table`). Traduire un titre change son ancre : chaque PR doit corriger les liens qui y mènent (voir DECISIONS.md, point 9).
- **Bloquant pour le lot 3** : `_plugins/cairn_builder.rb` lit `character-creation.md` et cherche des titres anglais précis (`Physique`, `Skin`, `Hair`, `Face`, `Speech`, `Clothing`, `Virtue`, `Vice`, `Bonds`, `Omens`, lignes 35 et 223). Traduire ces titres casse le générateur de personnage, sauf à adapter le plugin dans la même PR. Les autres plugins (`cairn_home.rb`, `cairn_document.rb`, `cairn_kettlewright.rb`…) n'ont pas été vérifiés en détail.
