# Plan de traduction de Cairn 2e édition

Le projet produit une traduction française du texte anglais de Cairn 2e édition. Il prolonge le travail de la première édition française et reprend ses formulations quand elles correspondent au texte actuel. Le [guide de localisation de Cairn](https://github.com/yochaigal/cairn/blob/6cec052c5fb7820d4b2b0d697046f837c68f7800/localization/localization-guide.md) recommande de travailler à partir du texte Markdown du dépôt.

## Sources de référence

| Source | Référence | Usage |
|---|---|---|
| Cairn 2e édition, Yochai Gal | [Dépôt amont au commit `6cec052`](https://github.com/yochaigal/cairn/tree/6cec052c5fb7820d4b2b0d697046f837c68f7800/second-edition) | Texte à traduire et référence pour les règles. |
| Cairn 1re édition française | [Site français](https://fr.cairnrpg.com/), [SRD français au commit `a9c1a53`](https://github.com/lecrapal/lecrapal.github.io/blob/a9c1a5353a7639a5f4baf0966f346566428a5fa2/cairn-srd.md) | Formulations et terminologie déjà publiées. Le [dépôt public](https://github.com/lecrapal/lecrapal.github.io) contient le SRD et le [domaine du site](https://github.com/lecrapal/lecrapal.github.io/blob/main/CNAME). Le [site de Cairn y renvoie](https://cairnrpg.com/localization/first-edition/french/). |
| Cairn 1re édition anglaise | [SRD anglais au commit `6cec052`](https://github.com/yochaigal/cairn/blob/6cec052c5fb7820d4b2b0d697046f837c68f7800/first-edition/cairn-srd.md) | Comparaison avec la V2 pour reconnaître les ajouts, changements et suppressions. |

## Ordre de travail

1. **Accueil pilote.** Traduire les trois paragraphes de `README.md`, comparer avec l'accueil et le SRD français V1, puis vérifier les extraits affichés par Jekyll. Cette page sert à valider la méthode et les crédits.
2. **Guide du joueur.** Suivre les lots 1 à 8 de l'[inventaire](INVENTAIRE.md), de la présentation aux règles, à la création de personnage et aux procédures. Le [lot 1 est déjà en revue dans la PR nº 4](https://github.com/nanodegauss/cairn-fr/pull/4). Poursuivre sa relecture en documentant les reprises et les changements par rapport à la V1.
3. **Guide du Gardien.** Prioriser les chapitres de règles recensés dans l'inventaire. Confirmer le périmètre des origines, du bestiaire, des tables, des aides de jeu et de l'interface avant de lancer leurs lots.

## Suivi et publication

- Utiliser l'[inventaire](INVENTAIRE.md) pour le périmètre des lots et les PR pour leur état. Une PR par lot permet de traduire, relire et valider sur GitHub.
- Appliquer les [décisions validées](DECISIONS.md) et le [glossaire](GLOSSAIRE.md). Consigner les nouveaux arbitrages dans ces fichiers avec leur référence à la PR.
- Suivre la [méthode et la liste de vérification](METHODE.md) avant de fusionner. Après fusion, vérifier le déploiement GitHub Pages et ouvrir les pages touchées sur le site.
- Lors d'une mise à jour amont, comparer l'ancien et le nouveau commit anglais sur les chemins concernés. Reporter les changements dans une PR dédiée et mettre à jour la référence du lot après relecture.
