---
layout: page
title: My Bookshelf
permalink: /bookshelf/
description: A searchable catalogue of books I have read across mathematics, science, engineering, philosophy, history and literature.
nav: true
nav_order: 7
---

{% assign books = site.books | sort: "title" %}

<div class="bookshelf-intro">
  <p class="bookshelf-eyebrow">READ · STUDY · EXPLORE</p>
  <p class="bookshelf-lede">A catalogue of books I have read across mathematics, science, engineering, philosophy, history and fiction. Search by title, author or topic, then narrow the list by subject, difficulty or reading status.</p>
  <p class="bookshelf-total"><strong>{{ books.size }}</strong> books in the catalogue</p>
</div>

<div class="bookshelf-toolbar" role="search" aria-label="Filter bookshelf">
  <label class="bookshelf-search">
    <span>Search the collection</span>
    <input id="bookshelf-search" type="search" placeholder="Title, author, subject or keyword…" autocomplete="off">
  </label>
  <label>
    <span>Subject</span>
    <select id="bookshelf-category">
      <option value="">All subjects</option>
      <option value="mathematics">Mathematics</option>
      <option value="number-theory">Number theory</option>
      <option value="computer-science">Computer science</option>
      <option value="engineering">Engineering</option>
      <option value="physics">Physics</option>
      <option value="medicine">Medicine</option>
      <option value="history">History</option>
      <option value="mystery-crime">Mystery &amp; crime</option>
      <option value="philosophy">Philosophy</option>
      <option value="literature">Literature</option>
      <option value="personal-development">Personal development</option>
      <option value="social-thought">Social thought</option>
      <option value="childrens-literature">Children's literature</option>
    </select>
  </label>
  <label>
    <span>Difficulty</span>
    <select id="bookshelf-level">
      <option value="">All levels</option>
      <option value="beginner">Beginner</option>
      <option value="intermediate">Intermediate</option>
      <option value="advanced">Advanced</option>
      <option value="research">Research</option>
      <option value="general-reader">General reader</option>
    </select>
  </label>
  <label>
    <span>Reading status</span>
    <select id="bookshelf-status">
      <option value="">Any status</option>
      <option value="owned">Owned</option>
      <option value="reading">Reading</option>
      <option value="read">Read</option>
      <option value="to-read">To read</option>
      <option value="unspecified">Unspecified</option>
    </select>
  </label>
  <label>
    <span>Sort by</span>
    <select id="bookshelf-sort">
      <option value="title">Title</option>
      <option value="author">Author</option>
    </select>
  </label>
</div>

<p class="bookshelf-results" id="bookshelf-results" aria-live="polite">Showing {{ books.size }} books</p>

<div class="bookshelf-grid" id="bookshelf-grid" data-cover-matches="{{ site.data.book_covers.size }}">
{% for book in books %}
  {% assign extra = site.data.book_enrichment[book.slug] %}
  {% assign category = extra.category | default: book.category %}
  {% assign subcategory = extra.subcategory | default: book.subcategory %}
  {% assign difficulty = book.difficulty | default: extra.difficulty | default: "General Reader" %}
  {% assign description = book.description | default: extra.description | default: book.remarks %}
  {% assign tags = book.tags | default: extra.tags %}
  {% assign series = book.series | default: extra.series %}
  {% assign series_number = book.series_number | default: extra.series_number %}
  {% assign cover_url = book.cover_url | default: site.data.book_covers[book.slug] %}
  {% assign status = book.reading_status | default: "Unspecified" %}
  {% capture searchable_text %}{{ book.title }} {{ book.author }} {{ category }} {{ subcategory }} {{ description }} {% for tag in tags %}{{ tag }} {% endfor %} {{ series }}{% endcapture %}
  <article class="bookshelf-card"
    data-book-card
    data-title="{{ book.title | downcase | escape }}"
    data-author="{{ book.author | downcase | escape }}"
    data-category="{{ category | slugify }}"
    data-level="{{ difficulty | slugify }}"
    data-status="{{ status | slugify }}"
    data-search="{{ searchable_text | strip_newlines | strip_html | downcase | escape }}">
    <div class="bookshelf-card-main">
      {% if book.cover or cover_url %}
        <div class="bookshelf-cover">
          <img
            src="{% if book.cover %}{{ book.cover | relative_url }}{% else %}{{ cover_url | escape }}{% endif %}"
            alt="Cover of {{ book.title | escape }}"
            loading="lazy"
            decoding="async"
            referrerpolicy="no-referrer"
            onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';"
          >
          <div class="bookshelf-cover-fallback bookshelf-cover-placeholder bookshelf-cover-{{ category | slugify }}" aria-hidden="true">
            <span class="bookshelf-cover-subject">{{ category }}</span>
            <span class="bookshelf-cover-mark">{{ category | slice: 0 }}</span>
            <span class="bookshelf-cover-title">{{ book.title }}</span>
            <span class="bookshelf-cover-author">{{ book.author }}</span>
          </div>
        </div>
      {% else %}
        <div class="bookshelf-cover bookshelf-cover-placeholder bookshelf-cover-{{ category | slugify }}" aria-hidden="true">
          <span class="bookshelf-cover-subject">{{ category }}</span>
          <span class="bookshelf-cover-mark">{{ category | slice: 0 }}</span>
          <span class="bookshelf-cover-title">{{ book.title }}</span>
          <span class="bookshelf-cover-author">{{ book.author }}</span>
        </div>
      {% endif %}
      <div class="bookshelf-card-copy">
        <p class="bookshelf-category">{{ category }}{% if subcategory %} <span> / {{ subcategory }}</span>{% endif %}</p>
        <h2 class="bookshelf-book-title">{{ book.title | escape }}</h2>
        <p class="bookshelf-author">{{ book.author | escape }}</p>
        <p class="bookshelf-description">{{ description | escape }}</p>
        {% if series %}<p class="bookshelf-series">{{ series }}{% if series_number %} · Book {{ series_number }}{% endif %}</p>{% endif %}
        <div class="bookshelf-badges">
          <span class="bookshelf-badge">{{ difficulty }}</span>
          <span class="bookshelf-badge bookshelf-status">{{ status }}</span>
        </div>
        {% if tags %}
          <div class="bookshelf-tags">
            {% for tag in tags limit:4 %}<span>{{ tag }}</span>{% endfor %}
          </div>
        {% endif %}
      </div>
    </div>
  </article>
{% endfor %}
</div>

<p id="bookshelf-empty" class="bookshelf-empty" hidden>No books match those filters. Try a broader search or clear one of the filters.</p>

<style>
.bookshelf-intro { max-width: 800px; margin: 0 0 1.6rem; }
.bookshelf-eyebrow { margin: 0 0 .45rem; color: var(--global-theme-color); font-size: .74rem; font-weight: 750; letter-spacing: .14em; }
.bookshelf-lede { margin: 0 0 .75rem; font-size: 1.05rem; line-height: 1.7; color: var(--global-text-color); }
.bookshelf-total { margin: 0; color: var(--global-text-color-light); font-size: .9rem; }
.bookshelf-total strong { color: var(--global-text-color); font-variant-numeric: tabular-nums; }
.bookshelf-toolbar { display: grid; grid-template-columns: minmax(220px,2fr) repeat(4,minmax(135px,1fr)); gap: .8rem; margin: 1.5rem 0 .75rem; padding: 1rem; border: 1px solid var(--global-divider-color); border-radius: .85rem; background: var(--global-card-bg-color, var(--global-bg-color)); }
.bookshelf-toolbar label { display: flex; min-width: 0; flex-direction: column; gap: .35rem; margin: 0; color: var(--global-text-color-light); font-size: .78rem; font-weight: 650; }
.bookshelf-toolbar input, .bookshelf-toolbar select { width: 100%; min-height: 42px; padding: .55rem .68rem; border: 1px solid var(--global-divider-color); border-radius: .55rem; color: var(--global-text-color); background: var(--global-bg-color); font: inherit; font-size: .88rem; }
.bookshelf-toolbar input:focus, .bookshelf-toolbar select:focus { outline: 2px solid color-mix(in srgb, var(--global-theme-color) 42%, transparent); outline-offset: 1px; }
.bookshelf-results { margin: .7rem 0 1rem; color: var(--global-text-color-light); font-size: .83rem; font-variant-numeric: tabular-nums; }
.bookshelf-grid { display: grid; grid-template-columns: repeat(2,minmax(0,1fr)); gap: .9rem; }
.bookshelf-card { min-width: 0; padding: .95rem; border: 1px solid var(--global-divider-color); border-radius: .9rem; background: var(--global-card-bg-color, var(--global-bg-color)); transition: border-color 150ms ease, transform 150ms ease; }
.bookshelf-card:hover { border-color: var(--global-theme-color); transform: translateY(-2px); }
.bookshelf-card[hidden] { display: none !important; }
.bookshelf-card-main { display: flex; align-items: flex-start; gap: .9rem; }
.bookshelf-cover { flex: 0 0 86px; width: 86px; min-height: 116px; overflow: hidden; border-radius: .5rem; border: 1px solid var(--global-divider-color); background: var(--global-bg-color); }
.bookshelf-cover img { display: block; width: 100%; height: 116px; object-fit: cover; }
.bookshelf-cover .bookshelf-cover-fallback { display: none; width: 100%; height: 116px; box-sizing: border-box; }
.bookshelf-cover-placeholder { display: flex; min-height: 116px; flex-direction: column; justify-content: space-between; padding: .55rem; background: linear-gradient(145deg, color-mix(in srgb, var(--global-theme-color) 24%, var(--global-bg-color)), var(--global-card-bg-color, var(--global-bg-color))); color: var(--global-text-color); }
.bookshelf-cover-subject { font-size: .48rem; line-height: 1.2; font-weight: 750; letter-spacing: .08em; text-transform: uppercase; }
.bookshelf-cover-mark { font-family: Georgia,serif; font-size: 2rem; line-height: 1; opacity: .78; }
.bookshelf-cover-title { display: -webkit-box; overflow: hidden; -webkit-box-orient: vertical; -webkit-line-clamp: 3; font-family: Georgia,serif; font-size: .64rem; font-weight: 700; line-height: 1.2; }
.bookshelf-cover-author { overflow: hidden; font-size: .48rem; line-height: 1.15; text-overflow: ellipsis; white-space: nowrap; opacity: .8; }
.bookshelf-card-copy { min-width: 0; flex: 1 1 auto; }
.bookshelf-category { margin: 0 0 .28rem; color: var(--global-theme-color); font-size: .67rem; font-weight: 750; letter-spacing: .04em; text-transform: uppercase; }
.bookshelf-category span { color: var(--global-text-color-light); font-weight: 500; letter-spacing: 0; text-transform: none; }
.bookshelf-book-title { margin: 0 0 .18rem; font-size: 1.02rem; line-height: 1.35; font-weight: 700; }
.bookshelf-author { margin: 0 0 .45rem; color: var(--global-text-color-light); font-size: .83rem; }
.bookshelf-description { margin: 0 0 .6rem; font-size: .84rem; line-height: 1.55; }
.bookshelf-series { margin: 0 0 .5rem; color: var(--global-text-color-light); font-size: .74rem; font-weight: 600; }
.bookshelf-badges, .bookshelf-tags { display: flex; flex-wrap: wrap; gap: .35rem; margin-top: .45rem; }
.bookshelf-badge { display: inline-flex; align-items: center; padding: .18rem .48rem; border: 1px solid var(--global-divider-color); border-radius: 999px; color: var(--global-text-color-light); font-size: .68rem; line-height: 1.35; }
.bookshelf-status { color: var(--global-text-color); }
.bookshelf-tags span { color: var(--global-text-color-light); font-size: .67rem; }
.bookshelf-tags span + span::before { content: "·"; margin-right: .35rem; }
.bookshelf-empty { margin: 1.4rem 0; padding: 1.1rem; border: 1px dashed var(--global-divider-color); border-radius: .8rem; color: var(--global-text-color-light); text-align: center; }
@media (max-width: 1050px) { .bookshelf-toolbar { grid-template-columns: repeat(2,minmax(0,1fr)); } .bookshelf-search { grid-column: 1 / -1; } }
@media (max-width: 700px) { .bookshelf-grid { grid-template-columns: 1fr; } .bookshelf-toolbar { grid-template-columns: 1fr 1fr; padding: .8rem; gap: .65rem; } .bookshelf-search { grid-column: 1 / -1; } .bookshelf-card { padding: .8rem; } }
@media (max-width: 380px) { .bookshelf-card-main { gap: .65rem; } .bookshelf-cover { flex-basis: 72px; width: 72px; } }
@media (prefers-reduced-motion: reduce) { .bookshelf-card { transition: none; } .bookshelf-card:hover { transform: none; } }
</style>

<script>
(function () {
  const cards = Array.from(document.querySelectorAll("[data-book-card]"));
  const search = document.getElementById("bookshelf-search");
  const category = document.getElementById("bookshelf-category");
  const level = document.getElementById("bookshelf-level");
  const status = document.getElementById("bookshelf-status");
  const sort = document.getElementById("bookshelf-sort");
  const results = document.getElementById("bookshelf-results");
  const empty = document.getElementById("bookshelf-empty");
  const grid = document.getElementById("bookshelf-grid");
  if (!grid || !search || !category || !level || !status || !sort) return;

  function applyFilters() {
    const term = search.value.trim().toLocaleLowerCase();
    let visible = 0;
    cards.forEach((card) => {
      const matches =
        (!term || card.dataset.search.includes(term)) &&
        (!category.value || card.dataset.category === category.value) &&
        (!level.value || card.dataset.level === level.value) &&
        (!status.value || card.dataset.status === status.value);
      card.hidden = !matches;
      if (matches) visible += 1;
    });
    results.textContent = "Showing " + visible + " of " + cards.length + " books";
    empty.hidden = visible !== 0;
  }

  function applySort() {
    const key = sort.value === "author" ? "author" : "title";
    cards.sort((a,b) => a.dataset[key].localeCompare(b.dataset[key]));
    cards.forEach((card) => grid.appendChild(card));
    applyFilters();
  }

  [search,category,level,status].forEach((control) => {
    control.addEventListener("input",applyFilters);
    control.addEventListener("change",applyFilters);
  });
  sort.addEventListener("change",applySort);
  applyFilters();
})();
</script>
