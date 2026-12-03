// Règles et tirage du jeu Undercover (utilisé par groupe.js, côté créateur du groupe).
//
// - Les innocents reçoivent tous le même personnage ; les imposteurs reçoivent tous un autre personnage
//   choisi par le moteur de similitude ci-dessous, selon la difficulté choisie dans le groupe.
// - Imposteurs : 1 jusqu'à 4 joueurs, puis un de plus à 5, 8 et 11 joueurs (ou le nombre choisi par le créateur).
// - Manches de mots : 2 avec un imposteur, +1 par imposteur supplémentaire.

// ===================== BARÈME DE SIMILITUDE (à modifier ici) =====================
const SIMILARITY = {
  // Points d'un tag commun aux deux persos, selon sa rareté (toutes catégories, Univers compris)
  rarityPoints: { 1: 5, 2: 15, 3: 45 },
  // false (règle actuelle) : un tag commun compte même si sa rareté diffère entre les deux persos :
  // il rapporte les points de la PLUS BASSE des deux raretés
  // (Feu ⭐⭐⭐ chez A et ⭐⭐ chez B : 15). La condition ⭐⭐⭐ ci-dessous exige toujours ⭐⭐⭐ chez les deux.
  // true : un tag commun ne compte que s'il a LA MÊME rareté chez les deux persos.
  requireSameRarity: false,
  // Condition obligatoire (toutes difficultés) : nombre minimum de tags communs ⭐⭐⭐ chez LES DEUX persos
  minSharedVeryRare: 1,
  // Fourchettes de score par difficulté : min inclus, max exclu (null = pas de maximum).
  // Normal n'a pas de maximum : une paire Facile (200 et plus) peut aussi tomber en Normal.
  difficulties: {
    facile: { label: "Facile", min: 200, max: null },
    normal: { label: "Normal", min: 110, max: null },
    difficile: { label: "Difficile", min: 75, max: 110 },
  },
  defaultDifficulty: "normal",
};
// ==================================================================================

const Undercover = {
  MIN_PLAYERS: 3,

  // Nombre d'imposteurs : réglage du créateur, ou automatique. Toujours moins de la moitié des joueurs.
  impostorCount(nPlayers, rule) {
    const auto = nPlayers <= 4 ? 1 : nPlayers <= 7 ? 2 : nPlayers <= 10 ? 3 : 4;
    const wanted = rule && rule !== "auto" ? Number(rule) : auto;
    const max = Math.max(1, Math.floor((nPlayers - 1) / 2));
    return Math.min(Math.max(1, wanted), max);
  },

  roundsFor(impostors) {
    return 2 + (impostors - 1);
  },

  // Personnages des mangas choisis : un slug, une liste de slugs, ou "tous" (vide = tous).
  // Les deux persos d'une paire peuvent venir de mangas différents.
  pool(data, univers) {
    const list = [].concat(univers || []).filter(Boolean);
    const all = !list.length || list.includes("tous");
    const out = [];
    Object.entries(data.mangas).forEach(([slug, m]) => {
      if (!all && !list.includes(slug)) return;
      m.characters.forEach((c) => out.push({ ...c, manga: slug, mangaTitle: m.title }));
    });
    return out;
  },

  // Score de similitude entre deux persos, recalculé à chaque fois à partir des tags et raretés actuels.
  // Renvoie { score, veryRare, common: [{ cat, value, rarity, a, b, points }] }
  similarity(a, b) {
    const S = SIMILARITY;
    let score = 0, veryRare = 0;
    const common = [];
    Object.keys(a.tags || {}).forEach((cat) => {
      const bVals = (b.tags || {})[cat] || [];
      const seen = new Set(); // un tag n'est jamais compté deux fois
      (a.tags[cat] || []).forEach((v) => {
        const n = normalizeSearch(v);
        if (seen.has(n)) return;
        const bv = bVals.find((x) => normalizeSearch(x) === n);
        if (bv === undefined) return;
        seen.add(n);
        const ra = tagRarity(a, cat, v), rb = tagRarity(b, cat, bv);
        if (S.requireSameRarity && ra !== rb) return; // même tag mais rareté différente : pas compté
        const r = Math.min(ra, rb);
        const points = S.rarityPoints[r] || 0;
        score += points;
        if (ra === 3 && rb === 3) veryRare++;
        common.push({ cat, value: v, rarity: r, a: ra, b: rb, points });
      });
    });
    return { score, veryRare, common };
  },

  difficulty(id) {
    return SIMILARITY.difficulties[id] || SIMILARITY.difficulties[SIMILARITY.defaultDifficulty];
  },

  // La paire est-elle jouable dans cette difficulté ? (condition ⭐⭐⭐ + fourchette de points)
  compatible(sim, diff) {
    return sim.veryRare >= SIMILARITY.minSharedVeryRare &&
      sim.score >= diff.min && (diff.max == null || sim.score < diff.max);
  },

  // Tire le perso des innocents, puis l'imposteur au hasard parmi les persos compatibles avec lui.
  // Si le premier perso tiré n'a aucun partenaire compatible, on en tire un autre.
  pickCharacters(data, univers, difficultyId) {
    const diff = Undercover.difficulty(difficultyId);
    const chars = Undercover.pool(data, univers);
    const order = chars.map((c) => c).sort(() => Math.random() - 0.5);
    for (const a of order) {
      const candidates = [];
      chars.forEach((b) => {
        if (b === a || (b.name === a.name && b.manga === a.manga)) return;
        const sim = Undercover.similarity(a, b);
        if (Undercover.compatible(sim, diff)) candidates.push({ b, sim });
      });
      if (!candidates.length) continue;
      const { b, sim } = candidates[Math.floor(Math.random() * candidates.length)];
      // révélation : les tags communs, les plus rares d'abord
      const shared = sim.common
        .slice()
        .sort((x, y) => y.rarity - x.rarity)
        .map((c) => ({ category: (data.tags[c.cat] && data.tags[c.cat].label) || c.cat, value: c.value, stars: c.rarity }));
      const pub = (c) => ({ name: c.name, image: c.image || null, manga: c.mangaTitle });
      return { innocent: pub(a), impostor: pub(b), shared, score: sim.score, difficulty: diff.label };
    }
    return null;
  },
};
