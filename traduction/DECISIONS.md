# Décisions de traduction

Statut : **tous les points validés par J le 2026-12-07**, sur la décision indiquée. Ce fichier fait foi, avec GLOSSAIRE.md.

## 1. Adresse au lecteur

Le texte anglais parle souvent aux joueurs à la 2e personne (« You're disoriented and shaken », table des cicatrices) et décrit sinon les PJ à la 3e personne.

- Options : vouvoiement ; tutoiement.
- Décision : **vouvoiement**, comme la VF V1. Le texte s'adresse au groupe autant qu'à une personne, et c'est l'usage le plus courant des livres de règles francophones. Le tutoiement donne un ton plus direct, plus « OSR fanzine ».

## 2. Genre et écriture inclusive

« Warden », « player », « hireling » sont neutres en anglais.

- Options : masculin générique ; doublets (« le Gardien ou la Gardienne ») ; point médian (« joueur·euse ») ; formulations épicènes quand c'est possible, masculin sinon.
- Décision : **formulations épicènes quand elles restent naturelles** (« le groupe », « chaque PJ », « la personne qui joue le Gardien » si besoin), masculin générique sinon. Pas de point médian, qui gêne la lecture et la recherche dans le site. Réserve de J : suivre l'original s'il est rédigé de façon inclusive. Constat : l'anglais est neutre par construction (« they » singulier, « the Warden », « players ») et ne marque pas d'écriture inclusive particulière ; la règle s'applique donc telle quelle, en restant attentif aux passages où l'auteur insiste sur la diversité.

## 3. Typographie

Décision (règles de l'Imprimerie nationale, usage courant) :
- Guillemets français « … » avec espaces insécables à l'intérieur.
- Espace insécable avant `: ; ! ?` et `»`. En Markdown, utiliser le caractère U+00A0 (ou U+202F, plus fin, avant `; ! ?`). Les deux s'affichent correctement dans le site ; à choisir un seul pour pouvoir chercher-remplacer.
- Apostrophe : typographique `’` ou droite `'`. Le texte anglais mélange les deux. Décision : **apostrophe droite** `'`, plus simple à taper et à rechercher ; le rendu reste correct.
- Titres : majuscule au premier mot seulement (« Exploration de donjon »), contrairement à l'anglais (« Dungeon Exploration »).
- Nombres : espace insécable comme séparateur de milliers (« 1 000 »), virgule décimale.

## 4. Termes de jeu

- Majuscule et gras : reproduire la mise en forme de l'original (gras pour les termes définis, italique pour les qualités comme _bulky_), sans ajouter de majuscule française aux noms communs (« la fatigue » vs « la Fatigue »). Décision : **majuscule initiale pour les termes de règles quand l'anglais en met** (Fatigue, Armure, Dégâts critiques), pour qu'on les repère.
- Abréviations : FOR, DEX, VOL, HP (gardé en anglais, voir GLOSSAIRE.md), po.

## 5. Notation des dés

- Options : `d6` (comme l'original) ; `D6` ; `1d6`.
- Décision : **garder la notation de l'original** (`d6`, `1d6`, `2d6`, `d8+d8`). Le site a un lanceur de dés (`_includes/cairn/dice-tray.html`, `jekyll-dice-tray`) qui repère peut-être ces notations dans le texte (non vérifié) : ne pas les modifier évite de le casser.

## 6. Unités

L'original utilise des pieds (« move up to 40ft »).
- Options : convertir en mètres arrondis (40 ft ≈ 12 m) ; garder les pieds ; formulation qualitative.
- Décision : **mètres arrondis** à un multiple pratique (40 ft → 12 m), sans mention des pieds. C'est le choix de la VF V1 (« jusqu'à 12 mètres »).

## 7. Noms de fichiers et adresses

- Options : garder les noms de fichiers anglais (`core-rules.md`) ; les renommer en français (`regles-de-base.md`).
- Décision : **garder les noms anglais**. Cela simplifie fortement la synchronisation avec le dépôt amont (les modifications de l'auteur tombent sur le même fichier) et évite de casser le plugin `cairn_builder.rb` qui lit `character-creation.md` par son chemin. Contrepartie : URL en anglais.

## 8. Titres lus par les plugins

`_plugins/cairn_builder.rb` cherche dans `character-creation.md` les titres `Physique`, `Skin`, `Hair`, `Face`, `Speech`, `Clothing`, `Virtue`, `Vice`, `Bonds`, `Omens`.
- Options : adapter le plugin aux titres français (modification de code, à refaire à chaque synchro amont si l'auteur le change) ; garder ces titres en anglais (incohérent à la lecture).
- Décision : **adapter le plugin** dans la PR du lot 3, avec un changement minimal et commenté. À confirmer quand on y arrivera.

## 9. Ancres et liens internes

Les titres génèrent des ancres (`#scars-table`) utilisées par des liens dans d'autres pages. Traduire un titre change l'ancre.
- Décision : **chaque PR corrige les liens qui visent les titres qu'elle traduit**, y compris dans des pages non encore traduites (recherche du motif `#ancre` dans le dépôt).

## 10. Synchronisation avec l'amont

- Décision : chaque PR de traduction indique le commit amont de référence (actuellement `6cec052`). Lors d'une synchro, `git diff <ancien>..<nouveau> -- second-edition/` montre ce qui a changé en anglais et donc ce qu'il faut retraduire.

## 11. Liens et mentions vers cairnrpg.com

- La VF V1 (fr.cairnrpg.com, équipe LeCrapal, Bruno Bord, David) reste en ligne pour la 1re édition. Décision : la créditer pour la terminologie reprise et, idéalement, prévenir son équipe du projet V2 (licence CC-BY-SA 4.0 : attribution requise si on reprend du texte, pas seulement des termes).
- Décision : garder les liens vers les ressources de l'auteur (boutique, PDF, Discord), ajouter sur l'accueil une mention « traduction non officielle » tant que l'auteur n'a pas validé, et créditer l'auteur et la licence comme le demande le guide de localisation.
