---
name: ajouter-perso
description: Ajoute des persos à Univers-Ranking, avec leur image AniList et leurs tags selon le guide. Si le manga n'existe pas encore, crée aussi le manga (fiche, groupes, tags Univers, carte du catalogue, style, affiche).
argument-hint: "<manga> : <noms des persos, ou consigne comme « les 40 plus iconiques »>"
disable-model-invocation: true
---

# Ajouter des persos (et au besoin un nouveau manga)

Demande : $ARGUMENTS

Suis les étapes dans l'ordre. Ce dossier contient deux scripts :
- `anilist.ps1` : recherches AniList (images des persos, affiches) ;
- `ajouter.ps1` : écrit les ajouts dans `data/mangas.json`.

Le skill `verifier-tags` sert à contrôler le résultat. Lance les scripts avec
`powershell -NoProfile -ExecutionPolicy Bypass -File <script> ...`.
Chaque script décrit ses options dans son en-tête.

## 1. Préparer

1. Lis **en entier** `data/guide-tags.md`, avec les définitions de chaque tag et les règles fixes. Relis
   aussi les règles sur les persos, les images et les groupes dans `CLAUDE.md`, et l'historique du
   manga concerné dans `docs/decisions.md`. Elles priment sur tes habitudes.
2. Lance `git pull`. Les éditeurs en ligne publient directement sur GitHub, donc la copie locale est
   souvent en retard.
3. Le site est servi depuis `main`, donc les données doivent y arriver. Si la branche actuelle n'est pas
   `main`, demande à l'utilisateur où commiter. Deux possibilités :
   - sur `main`, par un worktree temporaire (`git worktree add <scratchpad>/wt-main main`, travail
     dedans, puis `git worktree remove` après le push) ;
   - sur la branche actuelle.

## 2. Comprendre la demande

- **Le manga** : compare la demande aux slugs et aux titres de `data/mangas.json`, sans tenir compte des
  accents. S'il n'y est pas, c'est un nouveau manga : fais d'abord l'étape 3.
- **Les persos** : prends les noms donnés par l'utilisateur. Si c'est une consigne (« les 40 plus
  iconiques »), propose une liste :
  - pars de `anilist.ps1 -Liste <id de l'oeuvre>`, triée par rôle puis pertinence, et de ce que tu sais
    de la série ;
  - laisse de côté ceux qui sont déjà dans les données ;
  - montre la liste, groupe par groupe, et attends l'accord de l'utilisateur avant de tagger.

## 3. Nouveau manga seulement

Pose ces questions à l'utilisateur, avec AskUserQuestion, en proposant une réponse pour chacune :
- **les groupes** et leur ordre (ex. « Pourfendeurs > Piliers > Démons > Autres ») : id court en
  minuscules, plus un libellé français ;
- **les tags Univers** propres à la série. C'est la seule catégorie où un tag propre à une série est
  permis ;
- **combien de persos**, ou lesquels ;
- **la couleur néon** du manga. Elle doit être bien distincte des couleurs déjà prises : voir
  `MANGA_STYLE` dans `common.js`.

Puis :
1. **L'affiche** : `anilist.ps1 -Oeuvre "<titre>" -Type ANIME`. On prend l'affiche de l'ANIME, choix de
   l'utilisateur. Garde l'URL `coverImage` en `.../cover/large/...`.
2. **Dans le fichier d'ajouts** (étape 5) :
   - une ligne `@manga|slug|Titre|id:Libellé;id:Libellé` ;
   - une ligne `@tag|univers|Nom` par tag Univers, ajouté à la fin de la liste.
3. **`catalogue.html`** : ajoute une carte `<a class="card manga">` à la fin de la grille `.grid`.
   Place-la juste après la dernière carte existante, avant le `</div>` qui ferme `<div class="grid">`,
   avec Edit sur ce passage précis. Ne la place pas avec un script qui cherche le premier `</a>` ou
   `</div>` du fichier : l'en-tête en contient aussi, et la carte s'est déjà retrouvée hors de la
   grille, en énorme au-dessus des autres.
   Recopie exactement le format des cartes existantes :
   - `href="personnages.html?manga=<slug>"` et `style="--c1:<couleur>"` ;
   - l'`img.cover` avec l'affiche et `alt="Affiche de <titre de l'anime>"` ;
   - le `h3`, l'auteur et les faits (Parution ou Début, Statut).
4. **`common.js`** : ajoute à `MANGA_STYLE` la ligne
   `"<slug>": { kana: "<nom en katakana>", color: "<couleur>", cover: "<affiche>" }`.
   Le katakana est seulement décoratif.
5. **Le numéro de version** : incrémente `?v=N` dans **tous** les `*.html`, et le « currently v=N » de
   `CLAUDE.md`.

## 4. Pour chaque perso

1. **Le nom** : garde le nom usuel en France (ex. Krilin, Tortue Géniale), pas forcément celui d'AniList.
   Ne renomme jamais un perso existant. Si un nom pourrait se confondre avec un perso d'un autre manga,
   précise-le entre parenthèses, comme « Hanzo (Salamandre) ».
2. **Le groupe** : un id de groupe du manga. `ajouter.ps1` place le perso à la fin de son groupe. Ne
   réordonne jamais les persos : c'est l'utilisateur et son ami qui gèrent l'ordre.
3. **L'image** est obligatoire, dans le même ajout :
   - d'abord AniList : `anilist.ps1 -Perso "<nom>" -Media <id de l'oeuvre>`, ou la liste `-Liste`.
     Compare les noms sans accents ni voyelles longues (Tanjirou = Tanjiro), dans n'importe quel ordre de
     mots. Prends `image.large` ;
   - si AniList n'a rien de juste, cherche une autre source ;
   - si tu ne peux pas la télécharger, demande le fichier à l'utilisateur. Range-le au format AniList :
     portrait 2:3 en 460×690, tête vers le haut, dans `images/persos/<manga>/<slug>.jpg`, sans
     `imageSource`.
4. **Les tags, premier jet de mémoire** : choisis d'abord les tags avec ce que tu sais du perso, sans
   rien lire, d'après le guide, avec les noms exacts, accents compris, des listes de `data/mangas.json` :
   - catégories `physique`, `role`, `style-de-combat`, `caractere`, `univers` ;
   - au moins 3 tags Physique, 1 Rôle, 3 Caractère, et au moins un tag ⭐⭐⭐ hors Univers ;
   - 10 tags maximum par catégorie, et environ 5 tags ⭐⭐⭐ hors Univers ;
   - les cheveux noirs ou bruns n'ont pas de tag ;
   - un seul Protagoniste par manga ;
   - respecte les règles INTERDIT, MAX, MIN et UNIQUEMENT ;
   - les traits partagés par un groupe se taguent comme chez les membres déjà présents. Regarde un perso
     comparable avec `verifier.ps1 -Fiche "<nom>"`. Exemple : un Kage a Leader ⭐⭐⭐ et Kage ⭐⭐⭐ ;
   - aucun nouveau tag hors Univers sans l'accord de l'utilisateur. S'il manque un tag pour un trait
     important, signale-le ;
   - si une règle paraît impossible à respecter pour un perso, dis-le au lieu de forcer.
   Écris ce premier jet dans le fichier d'ajouts (étape 5), et note à part les faits dont tu n'es pas
   sûr.
5. **Rectifier avec la fiche wiki** : lis ensuite la page du perso sur le wiki fandom de la série, et
   corrige le premier jet. Ta mémoire est souvent incomplète ou fausse sur les chapitres récents : le
   wiki fait foi pour les faits.
   - Wikis : One Piece `https://onepiece.fandom.com/wiki/<Nom>`, Dragon Ball `dragonball.fandom.com`,
     Naruto `naruto.fandom.com`, Bleach `bleach.fandom.com`, Hunter x Hunter `hunterxhunter.fandom.com`.
     Le nom de page est le nom anglais, espaces remplacés par `_` (ex. `Scopper_Gaban`). Pour un nouveau
     manga, trouve son wiki fandom. Si la page n'existe pas, cherche le nom anglais avec la recherche du
     wiki.
   - Lis la page avec le **navigateur intégré** (outils `mcp__Claude_Browser__*`). Les wikis fandom
     refusent WebFetch (erreur 402), et l'accès à leur API par script est bloqué par la protection de
     Claude Code : ne les essaie pas.
     - Ouvre la première page avec `preview_start` et `url`, puis les suivantes avec `navigate` dans le
       même onglet.
     - Lis le texte de l'article avec `javascript_tool` :
       `document.querySelector('.mw-parser-output').innerText`, découpé en morceaux d'environ 12 000
       caractères (`.slice(a, b)`) si la page est longue. `get_page_text` coupe la page à sa limite.
     - Les parties utiles sont l'encadré du début (affiliations, métier, statut), Appearance,
       Personality, Relationships et Abilities and Powers.
     - Le site est autorisé une fois par l'utilisateur. Si le navigateur ou la page est refusé, dis-le
       et tague de mémoire.
   - Fais toi-même un résumé factuel en français, rangé ainsi : **Apparence** (taille, carrure, cheveux
     et leur couleur, barbe, moustache, cornes, cicatrices, lunettes, membre perdu, tenue, accessoires),
     **Combat** (armes, pouvoirs, fruit du démon et son type, techniques, Haki), **Rôle** (affiliations,
     titres, métier, rangs, famille, ennemi ou allié du héros, emprisonnement), **Caractère**.
   - Enregistre ces résumés dans un fichier de ton scratchpad, un bloc par perso avec l'URL lue :
     `wiki-<manga>.md`. Le relecteur le lira aussi : il n'a pas le navigateur.
   - Le wiki ne fournit que des **faits**. Le choix des tags et de leurs raretés suit toujours le guide :
     ses définitions et ses lignes ⭐ / ⭐⭐ / ⭐⭐⭐, ses règles fixes, et toutes les règles de l'étape 4.
     Un fait du wiki qui ne correspond à aucune définition ne donne pas de tag.
   - Compare le premier jet au résumé, tag par tag, et corrige le fichier d'ajouts :
     - un tag que le wiki contredit : retire-le ou change sa rareté ;
     - un trait que le wiki montre et qui a un tag dans les listes : ajoute-le, selon le guide ;
     - un fait dont tu doutais : confirme-le ou retire-le ;
     - un trait sur lequel le wiki ne dit rien : garde le choix du premier jet s'il est sûr, sinon
       retire-le.
   - Note chaque correction (« mémoire → wiki », avec la raison) : tu les montreras à l'utilisateur à
     l'étape 7.
   - Si aucune page n'est lisible, garde le premier jet et dis-le à l'utilisateur.

## 5. Écrire

1. Écris le fichier d'ajouts dans ton dossier scratchpad, en UTF-8, au format décrit en tête de
   `ajouter.ps1` :

```
@manga|demon-slayer|Demon Slayer|pourfendeurs:Pourfendeurs;demons:Démons     (nouveau manga seulement)
@tag|univers|Pilier                                                          (nouveau tag Univers)
=Tanjiro Kamado|demon-slayer|pourfendeurs|https://s4.anilist.co/file/anilistcdn/character/large/....png
physique|Cicatrice:3, Bijoux / Piercings:2, Cheveux rouges
role|Protagoniste:3, Frère / Soeur:3, Orphelin:2
style-de-combat|Katana:3, Épée:2
caractere|Joyeux:3, Courageux:2, Loyal
univers|Pilier
```

2. Lance `ajouter.ps1 -Fichier <fichier> -Essai`. Corrige toutes les erreurs : un doublon ou un nom très
   proche, un tag inconnu ou rangé dans une autre catégorie, une image ou un groupe manquant, plus de 10
   tags.
3. Relance sans `-Essai`. Le script n'écrit rien tant qu'il reste une erreur.

## 6. Vérifier

1. Lance `verifier.ps1`, puis `verifier.ps1 -Manga <slug>`. Corrige tout problème qui touche les nouveaux
   persos.
2. Lance `verifier.ps1 -Fiche "<nom>"` pour chaque nouveau perso jamais tiré dans Undercover. Propose une
   piste à l'utilisateur, mais ne force pas de rareté sans son accord.
3. Pour un nouveau manga, ouvre l'aperçu (`.claude/launch.json`) et vérifie la carte du catalogue, la
   liste des persos et une fiche perso, en lisant la page. Vérifie aussi que les images s'affichent.
   Pour la carte, vérifie dans la page (`javascript_tool`) qu'elle est dans la grille et en dernier :
   `document.querySelector('.grid > a.card:last-child').href` doit finir par `manga=<slug>`, et
   `document.querySelectorAll('main a.card:not(.grid > a)').length` doit valoir 0.
4. **Relecture** : lance le subagent `relecteur-tags` (outil Agent, `subagent_type: "relecteur-tags"`) sur
   les persos ajoutés, en lui donnant :
   - leurs noms exacts et leur manga ;
   - le chemin de `data/mangas.json` si tu travailles dans un worktree ;
   - le chemin du fichier `wiki-<manga>.md` de l'étape 4.5.
   Au-delà d'une vingtaine de persos, lance plusieurs relecteurs en parallèle, un par groupe ou par tranche
   d'une quinzaine.
   - Applique toi-même ses remarques de certitude **haute** quand elles corrigent clairement une erreur
     d'après le guide : un tag qui contredit sa définition, ou une rareté interdite. Passe par
     `ajouter.ps1` ou par une modification ciblée de `data/mangas.json`, puis relance `verifier.ps1`.
   - Garde les autres remarques (certitude moyenne ou basse, choix discutables, tags manquants) pour les
     montrer à l'utilisateur. Ne les applique pas sans son accord.

## 7. Terminer

1. **Montre à l'utilisateur** :
   - les persos ajoutés, par groupe, avec leurs tags ⭐⭐⭐ ;
   - ce que la lecture du wiki a changé dans ton premier jet (« mémoire → wiki »), en tableau ;
   - ce que le relecteur a corrigé, et ses remarques restantes en tableau, pour que l'utilisateur
     tranche ;
   - les cas douteux et ce qui manque (tags Physique, jamais tirés) ;
   - le nombre de paires avant et après.
2. **Note l'ajout dans `docs/decisions.md`**, section « Nouvelles décisions », daté : persos ajoutés,
   groupes, tags Univers, id AniList de l'oeuvre et de l'affiche, et décisions de l'utilisateur avec leur
   raison. Dans `CLAUDE.md`, mets seulement à jour le « currently v=N » si `catalogue.html` ou
   `common.js` a changé.
3. **Commite**, avec un message en anglais comme les autres commits du dépôt. Demande ensuite à
   l'utilisateur avant **chaque** `git push`.
4. **Tiens l'historique à jour** en silence dans `docs/decisions.md` (étape 2). Un nouveau manga avec ses persos
   est un gros ajout : dis-le en une phrase courte.
