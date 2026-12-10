# CLAUDE.md

Guidance for Claude Code in this repository. Kept short on purpose: it is loaded in every conversation. The full history of the user's decisions (with dates and reasons) is in `docs/decisions.md` — read it on demand (see "Decisions" below).

## Project

Univers-Ranking is a pop culture mini games website (French UI), hosted on GitHub Pages from the `main` branch root. Plain static HTML/CSS/JS — no build step, no dependencies, no tests. Pages `fetch` `data/mangas.json`, so preview through a local HTTP server (`file://` breaks the character pages). Pushing to `main` redeploys the site. node and python are not installed on the user's PC: use PowerShell.

## Workflow

- Always ask the user before every `git push`, for each change, even small ones and even if earlier pushes were approved. Commit locally, then ask.
- The editors commit straight to GitHub, so the local clone falls behind: always `git pull` before editing anything locally, especially `data/mangas.json`.
- Cache busting: every page loads `style.css?v=N` and `*.js?v=N` (currently `v=91`). When changing any CSS/JS, bump `N` in all `*.html` files.
- All pages share the same header/nav (logo = link to home, then Catalogue, Jeux; the footer has "Accueil"): keep them in sync. `anim.js` goes in every page's `<head>` right after style.css.
- Testing editors in the local preview browser: the user may have a real token in that browser's localStorage (`ur-github-token`). Never submit a fake token or call `storeToken` without checking it first, mock `fetch` before any action that could publish, and remove the mock as soon as the test ends (a leftover mock once broke the user's real "Publier").
- Scripts containing non-ASCII characters must be saved as UTF-8 **with BOM** (Windows PowerShell 5.1).

## Decisions

`docs/decisions.md` holds every past decision of the user (tags, rarities, characters, groups, images, Undercover scoring, design). Read it before changing tags, rarities, characters, groups, the Undercover scoring or the design, or when asked why something is the way it is. Some old notes there are obsolete: this file, `data/guide-tags.md` and the live data win. When the user makes a new decision, append it to the "Nouvelles décisions" section of `docs/decisions.md` (date, decision, reason); put it here only if it is a rule needed in every conversation.

## Pages

- `index.html` + `accueil.js` — home: full-screen pages (`.fp-panel`, wheel/swipe/arrow switching, footer panel `#bas` last), cyberpunk / futuristic Japanese style, NO images (never add pictures from the user's PC back without asking). `#jeux` opens page 2. Never put `.reveal` on an element that has its own `transition`.
- `jouer.html` + `jouer.js` — create a group (pseudo + 6-char code from `ABCDEFGHJKLMNPQRSTUVWXYZ23456789`) or join one. Pseudo in localStorage `ur-pseudo`.
- `groupe.html?code=XXXXXX[&hote=1][&jeu=…]` + `groupe.js` — serverless lobby (PeerJS 1.5.4 from unpkg, public broker). The host (`univers-ranking-<code>`) is authoritative and broadcasts `state = { players, game, rules, status }`; guests only render. Max 12 players; the group ends if the host leaves. Undercover game flow lives here too (secrets sent per player, host-time deadlines).
- `jeux-liste.js` — `GAMES` catalogue (`minPlayers`, editable `rules`: `number` / `select` / `toggle` / `multi`). Add games here. `jeux.html` — games menu.
- `undercover.js` — Undercover. ALL tuning lives in the `SIMILARITY` object at the top (rarity points, `requireSameRarity`, `minSharedVeryRare`, `difficulties`): change values there only. Use the `verifier-tags` skill for any pair count.
- `catalogue.html` + `catalogue.js` — universes with a search bar; cards use the AniList anime poster.
- `personnages.html?manga=<slug>` + `personnages.js` — character list, one heading per group, search by name.
- `personnage.html?manga=<slug>&perso=<name-slug>` + `personnage.js` — character sheet; "✎ Modifier les tags" edits tags/rarities (categories are edited only in tags.html).
- `outil.html` + `outil.js` — "Modifier la liste": names, groups and order only.
- `tags.html` + `tags.js` — everything tag-related (categories, tags, holders, rarities, moves, multi-criteria search).
- `github-panel.js` — shared GitHub panel: token login, branch picker, publish `data/mangas.json` through the contents API with the last known `sha` (concurrent edits are refused, not overwritten), `putFile()`.
- `image-editor.js` — portrait crop editor.
- `common.js` — shared helpers (`loadData()`, `slugify()`, `groupCharacters()`, `persoAvatar()`, `tagRarity()` / `setTagRarity()`, `EXCLUSIVE_TAGS` / `conflictingTag()`, `renameTagValue()`, `MANGA_STYLE`, search helpers…). Use `askConfirm()` / `askText()` / `askChoice()`, never the browser's `confirm()` / `prompt()` (the Claude app's browser silently answers "no").
- `style.css` — shared styles: tokens `--bg #050a09`, `--card`, `--accent #00ffa9` (text on it `--on-accent`), `--accent-2 #ff3fd8` used sparingly; chamfered corners need the shared "Coins coupés" rule at the end of the file. Japanese text is decoration only (`aria-hidden` or CSS `content`); every useful text stays in French.
- `.nojekyll` — GitHub Pages serves files as-is.

## Data (`data/mangas.json`)

Single source of truth: `{ tags: { <cat>: { label, values: [...] } }, mangas: { <slug>: { title, groups: [{ id, label }], characters: [{ name, group, image?, imageSource?, imageCrop?, tags: { <cat>: [values] }, tagRarity?: { <cat>: { <tag>: 2|3 } } }] } } }`.

- Characters are sorted by group (in `groups` order) and, inside a group, by an order the user and their friend manage by hand: never reorder characters or pick a position by importance — append new characters at the end of their group. A character's URL is derived from its name.
- Images (user rule): every NEW manga or character gets its image in the same change, without being asked. AniList first (character `image` = AniList `image.large` URL; manga = AniList anime poster in the catalogue and `MANGA_STYLE[slug].cover`). Otherwise another source, and if it cannot be downloaded, ask the user for the file and store it as a 460×690 (2:3) portrait with the head near the top in `images/persos/<manga>/<slug>.jpg`. Never restore the deleted `images/personnages/`, `images/accueil/` or `images/catalogue/`.
- Use the `ajouter-perso` skill to add characters or a manga.

## Tags

- Read `data/guide-tags.md` before assigning tags or rarities and follow it (it wins over older notes). Its "### Règles" section is machine-readable by `verifier.ps1`.
- Categories: `physique`, `role`, `style-de-combat` (label "Combat"), `caractere`, and `univers` (the ONLY category allowed series-specific tags). Each tag belongs to exactly one category; use the exact accented spellings; new tags go at the end of their category list; a category slug never changes on rename. Don't add tags the user didn't ask for.
- Rarity belongs to each character/tag pair (`tagRarity`: only 2 and 3 stored, missing = ⭐). Max 10 tags per category per character. The tools must NOT enforce rarity caps or block a 6th ⭐⭐⭐: the user picks every rarity by hand.
- Deleted tags, never recreate: Homme, Humain, Cheveux courts, Mince, Vampire, Monstre, Survivant, Combattant.

## Skills and agents (`.claude/`)

- `verifier-tags` — `verifier.ps1` (~4 s) reads the live data, the guide's rules and `SIMILARITY`: rule violations, missing images, pairs per difficulty, never-drawn characters, `-Paires`, `-Fiche "<name>"`, `-Manga`. Use it instead of throwaway scripts. A new rule format in the guide shows as "Règle non comprise par le script": extend the script.
- `ajouter-perso` (user-only, `/ajouter-perso <manga> : <persos>`) — adds characters, or a whole manga; `anilist.ps1` searches AniList, `ajouter.ps1 -Fichier <file> [-Essai]` writes the additions and refuses everything on any error.
- Agent `relecteur-tags` (Sonnet, read-only) — reviews the meaning of tags and rarities against the guide and returns doubtful cases with a certainty level. Agents load at session start: an edited agent only works in the next session.
