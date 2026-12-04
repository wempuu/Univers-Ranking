// Liste des personnages d'un manga : personnages.html?manga=<slug>
// Les données viennent de data/mangas.json (modifiable avec outil.html).

(async () => {
  const slug = new URLSearchParams(location.search).get("manga");
  const content = document.getElementById("content");
  const cover = document.getElementById("cover");

  let mangas;
  try {
    mangas = await loadMangas();
  } catch (e) {
    cover.remove();
    content.appendChild(emptyBlock("⚠️", "Erreur de chargement", e.message));
    return;
  }

  const manga = mangas[slug];
  if (!manga) {
    cover.remove();
    content.appendChild(emptyBlock("🔍", "Ce manga n'existe pas", "Retourne au catalogue pour en choisir un."));
    return;
  }

  document.title = `${manga.title} · Personnages · Univers Ranking`;
  document.getElementById("title").textContent = manga.title;
  // Couverture AniList du manga ; à défaut, bloc décoratif avec le nom en katakana
  const look = MANGA_STYLE[slug];
  if (look && look.cover) {
    const img = document.createElement("img");
    img.className = "manga-head-cover";
    img.src = look.cover;
    img.alt = `Couverture de ${manga.title}`;
    cover.replaceWith(img);
  } else if (look) {
    cover.textContent = look.kana;
    cover.style.setProperty("--n", [...look.kana].length);
    cover.style.setProperty("--c1", look.color);
  } else {
    cover.remove();
  }

  const edit = document.getElementById("edit-link");
  edit.href = `outil.html?manga=${encodeURIComponent(slug)}`;
  edit.hidden = false;

  if (manga.characters.length === 0) {
    content.appendChild(emptyBlock("📝", "Liste à venir", `Les personnages de ${manga.title} arrivent bientôt.`));
    return;
  }

  // Barre de recherche : nom du personnage
  const sections = []; // { title, list }
  const search = createSearchBar({
    placeholder: "Rechercher un personnage…",
    onSearch: (query) => {
      let shown = 0;
      sections.forEach(({ title, list }) => {
        let inSection = 0;
        list.querySelectorAll("li").forEach((li) => {
          const ok = matchesSearch(li.dataset.search, query);
          li.hidden = !ok;
          if (ok) inSection++;
        });
        list.hidden = inSection === 0;
        if (title) title.hidden = inSection === 0;
        shown += inSection;
      });
      noResult.hidden = shown > 0;
      search.setCount(query ? `${shown} personnage${shown > 1 ? "s" : ""}` : "");
    },
  });
  content.appendChild(search.el);
  const noResult = document.createElement("p");
  noResult.className = "search-empty muted-small";
  noResult.textContent = "Aucun personnage ne correspond à ta recherche.";
  noResult.hidden = true;
  content.appendChild(noResult);

  groupCharacters(manga).forEach((group) => {
    if (group.characters.length === 0) return;
    let h2 = null;
    if (group.label) {
      h2 = document.createElement("h2");
      h2.className = "section-title";
      h2.textContent = group.label;
      content.appendChild(h2);
    }
    const list = document.createElement("ul");
    list.className = "char-list";
    sections.push({ title: h2, list });
    group.characters.forEach((perso) => {
      const li = document.createElement("li");
      li.dataset.search = searchText([perso.name]);
      const a = document.createElement("a");
      a.href = `personnage.html?manga=${encodeURIComponent(slug)}&perso=${encodeURIComponent(slugify(perso.name))}`;
      a.appendChild(persoAvatar(perso));
      const span = document.createElement("span");
      span.textContent = perso.name;
      a.appendChild(span);
      li.appendChild(a);
      list.appendChild(li);
    });
    content.appendChild(list);
  });
})();
