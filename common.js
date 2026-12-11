// Fonctions partagées par les pages personnages, fiche personnage et outil d'édition.

const DATA_URL = "data/mangas.json";

// "Monkey D. Luffy" -> "monkey-d-luffy" (sert d'identifiant dans les URL)
function slugify(text) {
  return text
    .normalize("NFD").replace(/[̀-ͯ]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "");
}

// Nom de chaque manga en katakana, sa couleur néon et sa couverture AniList (lien direct vers le CDN d'AniList).
const MANGA_STYLE = {
  "one-piece": { kana: "ワンピース", color: "#ff2d55", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx21-ELSYx3yMPcKM.jpg" },
  "dragon-ball": { kana: "ドラゴンボール", color: "#ff8a1f", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx813-ZhnFNOeCU5dQ.png" }, // affiche de Dragon Ball Z
  "naruto": { kana: "ナルト", color: "#ffc21a", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx1735-kGfVm0YqCPcu.png" }, // affiche de Naruto: Shippuuden
  "bleach": { kana: "ブリーチ", color: "#00e5ff", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx269-d2GmRkJbMopq.png" },
  "hunter-x-hunter": { kana: "ハンター×ハンター", color: "#3dff8f", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx11061-y5gsT1hoHuHw.png" }, // affiche de HUNTER×HUNTER (2011)
  "fairy-tail": { kana: "フェアリーテイル", color: "#a66bff", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx20626-9LTreIofBgnu.jpg" }, // affiche de FAIRY TAIL (2014)
  "jujutsu-kaisen": { kana: "ジュジュツカイセン", color: "#4a6dff", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx113415-LHBAeoZDIsnF.jpg" },
  "my-hero-academia": { kana: "ボクノヒーローアカデミア", color: "#00c46a", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx21459-nYh85uj2Fuwr.jpg" },
  "tokyo-ghoul": { kana: "トーキョーグール", color: "#e8ecff", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx102351-yD3Ty9YZFMsf.jpg" },
  "demon-slayer": { kana: "キメツノヤイバ", color: "#ff5fa2", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx101922-WBsBl0ClmgYL.jpg" },
  "attack-on-titan": { kana: "シンゲキノキョジン", color: "#d08a4a", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx16498-buvcRTBx4NSm.jpg" },
  "jojo": { kana: "ジョジョ", color: "#e040fb", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx20474-xuqem5GBlBtb.jpg" },
  "kingdom": { kana: "キングダム", color: "#c1121f", cover: "https://s4.anilist.co/file/anilistcdn/media/anime/cover/large/bx113108-ArjAmFLubVyu.jpg" },
};

// Fichier complet : { tags: { <tag-slug>: { label } }, mangas: { <manga-slug>: { title, characters } } }
// Un personnage : { name, tags: { <tag-slug>: [valeurs] } }
async function loadData() {
  const res = await fetch(DATA_URL, { cache: "no-store" });
  if (!res.ok) throw new Error(`Impossible de charger ${DATA_URL} (${res.status})`);
  return res.json();
}

async function loadMangas() {
  return (await loadData()).mangas;
}

function isValidData(d) {
  return !!d && typeof d === "object" && !!d.tags && !!d.mangas &&
    Object.values(d.mangas).every((m) => Array.isArray(m.characters) && m.characters.every((c) => typeof c.name === "string"));
}

// Valeurs possibles d'une catégorie de tags, pour les suggestions :
// d'abord celles prévues dans data.tags[slug].values (dans leur ordre), puis celles déjà utilisées (tous mangas confondus)
function knownTagValues(data, tagSlug) {
  const planned = (data.tags[tagSlug] && data.tags[tagSlug].values) || [];
  const used = new Set();
  Object.values(data.mangas).forEach((m) =>
    m.characters.forEach((c) => ((c.tags && c.tags[tagSlug]) || []).forEach((v) => used.add(v))));
  planned.forEach((v) => used.delete(v));
  return [...planned, ...[...used].sort((a, b) => a.localeCompare(b, "fr"))];
}

// Rareté d'un tag CHEZ UN PERSONNAGE (pas globale) : perso.tagRarity = { <cat>: { <tag>: 2 | 3 } }.
// Un tag absent de tagRarity vaut 1 (⭐ Commun). Le même tag peut avoir une rareté différente selon le perso.
const RARITY_LABELS = { 1: "Commun", 2: "Rare", 3: "Très rare" };
const MAX_TAGS_PER_CATEGORY = 10;// Tags qui s'excluent : un perso ne peut pas avoir les deux (même catégorie)
const EXCLUSIVE_TAGS = [
  ["style-de-combat", "Armes à distance", "Armes à feu"],
];
// Renvoie le tag déjà porté par le perso qui empêche d'ajouter `value`, ou null
function conflictingTag(perso, tagSlug, value) {
  const has = (v) => ((perso.tags || {})[tagSlug] || []).find((x) => normalizeSearch(x) === normalizeSearch(v));
  for (const [cat, a, b] of EXCLUSIVE_TAGS) {
    if (cat !== tagSlug) continue;
    if (normalizeSearch(value) === normalizeSearch(a) && has(b)) return has(b);
    if (normalizeSearch(value) === normalizeSearch(b) && has(a)) return has(a);
  }
  return null;
}
function tagRarity(perso, tagSlug, value) {
  const r = perso && perso.tagRarity && perso.tagRarity[tagSlug];
  if (!r) return 1;
  const key = Object.keys(r).find((k) => normalizeSearch(k) === normalizeSearch(value));
  const n = key ? r[key] : 1;
  return n === 2 || n === 3 ? n : 1;
}
// Change la rareté d'un tag chez un perso (1 = on retire l'entrée, c'est la valeur par défaut)
function setTagRarity(perso, tagSlug, value, n) {
  const all = (perso.tagRarity = perso.tagRarity || {});
  const r = (all[tagSlug] = all[tagSlug] || {});
  Object.keys(r).forEach((k) => { if (normalizeSearch(k) === normalizeSearch(value)) delete r[k]; });
  if (n === 2 || n === 3) r[value] = n;
  if (!Object.keys(r).length) delete all[tagSlug];
  if (!Object.keys(all).length) delete perso.tagRarity;
}
function rarityStars(n) {
  return "⭐".repeat(n);
}

// Renomme un tag d'une catégorie chez TOUS les persos (tous mangas) et dans la liste de la catégorie.
// Si `to` existe déjà dans la catégorie, les deux tags sont fusionnés (le perso garde la plus haute rareté).
// Renvoie le nom final du tag.
function renameTagValue(data, cat, from, to) {
  const same = (a, b) => normalizeSearch(a) === normalizeSearch(b);
  const target = knownTagValues(data, cat).find((x) => same(x, to) && !same(x, from)) || to;
  const rename = (vals) => {
    const out = [];
    vals.forEach((x) => { const y = same(x, from) ? target : x; if (!out.some((z) => same(z, y))) out.push(y); });
    return out;
  };
  Object.values(data.mangas).forEach((m) => m.characters.forEach((c) => {
    const vals = (c.tags || {})[cat];
    if (!vals || !vals.some((x) => same(x, from))) return;
    // un renommage garde la rareté du perso ; une fusion garde la plus haute des deux
    const had = vals.some((x) => same(x, target) && !same(x, from));
    const r = had ? Math.max(tagRarity(c, cat, from), tagRarity(c, cat, target)) : tagRarity(c, cat, from);
    c.tags[cat] = rename(vals);
    setTagRarity(c, cat, from, 1);
    setTagRarity(c, cat, target, r);
  }));
  const t = data.tags[cat];
  if (t.values) t.values = rename(t.values);
  return target;
}

// Catégorie (autre que `exceptCat`) qui contient déjà ce tag, ou null : un tag n'appartient qu'à une catégorie
function tagCategoryOf(data, value, exceptCat) {
  return Object.keys(data.tags).find((slug) => slug !== exceptCat &&
    knownTagValues(data, slug).some((x) => normalizeSearch(x) === normalizeSearch(value))) || null;
}

// Persos qui ont TOUS les critères [{ cat, value }] (catégories mélangées possibles)
function charactersWithTags(data, criteria) {
  const norm = (s) => normalizeSearch(s);
  const out = [];
  Object.entries(data.mangas).forEach(([slug, m]) => m.characters.forEach((c) => {
    const ok = criteria.every(({ cat, value }) => ((c.tags || {})[cat] || []).some((v) => norm(v) === norm(value)));
    if (ok) out.push({ c, manga: slug, mangaTitle: m.title });
  }));
  return out;
}

// Découpe les personnages par catégorie, dans l'ordre de manga.groups.
// Un perso sans catégorie connue va dans la dernière. Sans catégories : un seul bloc sans titre.
function groupCharacters(manga) {
  const groups = manga.groups || [];
  if (groups.length === 0) return [{ id: null, label: null, characters: manga.characters }];
  const ids = groups.map((g) => g.id);
  const fallback = ids[ids.length - 1];
  return groups.map((g) => ({
    ...g,
    characters: manga.characters.filter((c) => (ids.includes(c.group) ? c.group : fallback) === g.id),
  }));
}

// Portrait d'un personnage : son image (champ `image`) ou, à défaut, ses initiales sur un dégradé
function persoAvatar(perso, className = "avatar") {
  if (perso.image) {
    const img = document.createElement("img");
    img.className = className;
    img.src = perso.image;
    img.alt = perso.name;
    img.loading = "lazy";
    return img;
  }
  const div = document.createElement("div");
  div.className = `${className} avatar-initials`;
  const words = perso.name.replace(/\(.*?\)/g, "").split(/\s+/).filter((w) => w && !/^[A-Z]\.$/.test(w));
  div.textContent = ((words[0] || "?")[0] + (words.length > 1 ? words[words.length - 1][0] : "")).toUpperCase();
  let h = 0;
  for (const ch of perso.name) h = (h * 31 + ch.charCodeAt(0)) % 360;
  div.style.background = `linear-gradient(135deg, hsl(${h} 70% 45%), hsl(${(h + 60) % 360} 70% 35%))`;
  div.setAttribute("aria-label", perso.name);
  return div;
}

// ---------- Fenêtres de dialogue ----------
// Remplacent confirm() et prompt() du navigateur, que certains navigateurs (ex. le navigateur
// intégré de l'app Claude) bloquent en répondant « non » sans rien afficher.

function openDialog({ message, input, choices, defaultValue = "", okLabel = "OK", danger = false }) {
  return new Promise((resolve) => {
    const overlay = document.createElement("div");
    overlay.className = "modal-overlay";
    if (choices) input = true; // une liste déroulante se comporte comme un champ : valeur ou null
    overlay.innerHTML = `
      <form class="modal" role="dialog" aria-modal="true">
        <p class="dialog-message"></p>
        ${choices ? '<select class="tool-input dialog-input"></select>' : input ? '<input class="tool-input dialog-input" autocomplete="off">' : ""}
        <div class="tool-bar modal-actions">
          <button type="submit" class="btn"></button>
          <button type="button" class="btn ghost" data-r="cancel">Annuler</button>
        </div>
      </form>`;
    const form = overlay.querySelector("form");
    overlay.querySelector(".dialog-message").textContent = message;
    const ok = overlay.querySelector('button[type="submit"]');
    ok.textContent = okLabel;
    if (danger) ok.classList.add("danger");
    const field = overlay.querySelector(".dialog-input");
    if (choices) choices.forEach(([value, label]) => field.add(new Option(label, value)));
    if (field) field.value = defaultValue || (choices && choices[0] ? choices[0][0] : "");

    const done = (value) => {
      overlay.remove();
      document.removeEventListener("keydown", onKey, true);
      resolve(value);
    };
    const cancel = () => done(input ? null : false);
    const onKey = (e) => { if (e.key === "Escape") { e.preventDefault(); e.stopPropagation(); cancel(); } };
    document.addEventListener("keydown", onKey, true);
    form.addEventListener("submit", (e) => { e.preventDefault(); done(input ? field.value : true); });
    overlay.querySelector('[data-r="cancel"]').addEventListener("click", cancel);
    overlay.addEventListener("click", (e) => { if (e.target === overlay) cancel(); });

    document.body.appendChild(overlay);
    (field || ok).focus();
    if (field && field.select) field.select();
  });
}

// Oui / non : résout true ou false
function askConfirm(message, { okLabel = "Confirmer", danger = false } = {}) {
  return openDialog({ message, okLabel, danger });
}

// Texte : résout la saisie, ou null si annulé
function askText(message, defaultValue = "", okLabel = "Valider") {
  return openDialog({ message, input: true, defaultValue, okLabel });
}

// Choix dans une liste : choices = [[valeur, libellé], …] ; résout la valeur choisie, ou null si annulé
function askChoice(message, choices, defaultValue = "", okLabel = "Valider") {
  return openDialog({ message, choices, defaultValue, okLabel });
}

// ---------- Recherche ----------

// Texte comparable : minuscules, sans accents ni ponctuation ("Corazón" -> "corazon")
function normalizeSearch(text) {
  return String(text).normalize("NFD").replace(/[̀-ͯ]/g, "").toLowerCase().replace(/[^a-z0-9]+/g, " ").trim();
}

// Barre de recherche réutilisable. `onSearch(query normalisée)` est appelé à chaque frappe.
// Raccourcis : « / » met le curseur dans la barre, Échap la vide.
function createSearchBar({ placeholder, onSearch }) {
  const wrap = document.createElement("div");
  wrap.className = "search-bar";
  wrap.innerHTML = `
    <span class="search-icon" aria-hidden="true">🔍</span>
    <input type="search" autocomplete="off" spellcheck="false">
    <span class="search-count muted-small" aria-live="polite"></span>
    <button type="button" class="search-clear" title="Effacer la recherche" aria-label="Effacer la recherche" hidden>✕</button>`;
  const input = wrap.querySelector("input");
  const clearBtn = wrap.querySelector(".search-clear");
  input.placeholder = placeholder;
  input.setAttribute("aria-label", placeholder);
  const run = () => {
    clearBtn.hidden = input.value === "";
    onSearch(normalizeSearch(input.value));
  };
  const clear = () => { input.value = ""; run(); input.focus(); };
  input.addEventListener("input", run);
  input.addEventListener("keydown", (e) => { if (e.key === "Escape") clear(); });
  clearBtn.addEventListener("click", clear);
  document.addEventListener("keydown", (e) => {
    if (e.key === "/" && !/^(INPUT|TEXTAREA|SELECT)$/.test(document.activeElement.tagName)) {
      e.preventDefault();
      input.focus();
    }
  });
  return {
    el: wrap,
    setCount: (text) => { wrap.querySelector(".search-count").textContent = text; },
  };
}

// Texte de recherche d'un élément : plusieurs libellés (nom, tags…) normalisés et séparés,
// pour qu'une recherche ne puisse pas déborder d'un libellé sur le suivant
function searchText(labels) {
  return labels.map(normalizeSearch).filter(Boolean).join(" | ");
}

// La recherche doit correspondre au DÉBUT d'un mot, et ses lettres et mots doivent se suivre dans l'ordre :
// « on » trouve « One Piece » mais pas « Dragon Ball » ; « monkey d » trouve « Monkey D. Luffy ».
function matchesSearch(haystack, query) {
  return !query || (" " + haystack).includes(" " + query);
}

function emptyBlock(emoji, title, text) {
  const div = document.createElement("div");
  div.className = "empty";
  div.innerHTML = `<div class="emoji"></div><h2></h2><p></p>`;
  div.querySelector(".emoji").textContent = emoji;
  div.querySelector("h2").textContent = title;
  div.querySelector("p").textContent = text;
  return div;
}
