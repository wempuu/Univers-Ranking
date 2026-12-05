---
name: verifier-tags
description: Vérifie les tags d'Univers-Ranking et compte les paires Undercover. Contrôle les règles fixes de data/guide-tags.md, les minimums de tags et les images, compte les paires Facile / Normal / Difficile, liste les persos jamais tirés, liste des paires ou montre la fiche d'un perso. À utiliser quand l'utilisateur demande un compte ou une liste de paires, les persos jamais tirés, une vérification des tags, ou après toute modification des tags, des raretés ou du barème.
argument-hint: "[paires facile|normal|difficile | paires 180+ | fiche <perso> | manga <slug>]"
---

# Vérifier les tags et les paires Undercover

Tout le calcul est fait par `verifier.ps1`, dans ce dossier. Il lit à chaque fois les données
(`data/mangas.json`), les règles fixes du guide (`data/guide-tags.md`, section « 2. Règles fixes ») et le
barème `SIMILARITY` de `undercover.js`. Rien n'est recopié dans le script : il suit toujours les données
et le barème actuels. Ne recalcule jamais les paires à la main ou avec un script jetable : lance celui-ci.

## Lancer le script

Depuis la racine du dépôt (ou n'importe où, le script trouve le dépôt tout seul) :

```
powershell -NoProfile -ExecutionPolicy Bypass -File .claude/skills/verifier-tags/verifier.ps1 [options]
```

| Demande de l'utilisateur | Options |
|---|---|
| Vérification complète, « récap des paires », « combien de paires », « jamais tirés » | (aucune) |
| « liste 20 paires faciles » | `-Paires -Difficulte facile -Limite 20` |
| « 10 paires normales et 10 difficiles » | deux appels : `-Paires -Difficulte normal -Aleatoire -Limite 10`, puis `difficile` |
| « paires à 180 et plus », « paires à 110 » | `-Paires -Min 180` (ajoute `-Max 120` pour une fourchette) |
| « les paires de Omoi », « avec qui Uub peut tomber » | `-Paires -Perso "Omoi"` |
| fiche d'un perso (ses tags et ses partenaires) | `-Fiche "Uub"` |
| limiter à des mangas | `-Manga naruto,bleach` (avec n'importe quel mode) |
| vérifier une autre copie (worktree, test) | `-Data <chemin>/data/mangas.json` |

- `-Aleatoire` tire des paires au hasard au lieu des meilleurs scores (pour des exemples variés).
- `-Difficulte` utilise les fourchettes de `undercover.js` : une paire Facile peut aussi tomber en Normal.
- Un nom de perso partiel marche (`-Fiche "Barbe Noire"`) s'il n'en désigne qu'un.

## Lire le résultat

Rapport complet :
1. **Règles du guide** : chaque infraction (INTERDIT, MAX, MIN, UNIQUEMENT, RÉSERVÉ, SI, UN PAR MANGA,
   JAMAIS, OBLIGATOIRE) et les persos sans image. Une ligne « Règle non comprise par le script » veut dire
   qu'une règle du guide a un format nouveau : vérifie-la à la main et, si le format est stable, ajoute-le
   au script.
2. **Conseils** : avertissements non bloquants (plus de 5 tags ⭐⭐⭐ hors Univers).
3. **Undercover** : nombre de paires par difficulté (dont paires entre mangas) et persos jamais tirés.

## Répondre à l'utilisateur

- En français, en reprenant les chiffres du script tels quels.
- Ne présente pas les infractions connues et déjà acceptées comme nouvelles. Exemple : les persos à moins
  de 3 tags Physique, dont les traits n'ont pas de tag, comme les cheveux noirs. Dis plutôt ce qui a changé
  depuis la dernière fois : nouveaux problèmes, persos qui deviennent tirables ou ne le sont plus,
  évolution du nombre de paires.
- Pour un perso jamais tiré, `-Fiche` aide à proposer une piste. Exemple : aucun tag ⭐⭐⭐ partagé avec
  un autre perso. Ne change aucun tag sans l'accord de l'utilisateur.
