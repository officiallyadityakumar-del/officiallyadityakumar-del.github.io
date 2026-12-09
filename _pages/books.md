---
layout: page
title: My Bookshelf
permalink: /bookshelf/
description: Books owned, currently being read, and completed.
nav: false
nav_order: 7
---

The bookshelf includes both books I own and books I have read. Reading status is shown separately so that ownership is not mistaken for having completed a book.

{% assign books = site.books | sort: "title" %}
{% if books.size == 0 %}
The bookshelf is ready for entries. Books will appear here as they are added.
{% else %}
{% for book in books %}
<div class="row align-items-start mb-4">
{% if book.cover %}<div class="col-4 col-md-2"><img src="{{ book.cover | relative_url }}" alt="Cover of {{ book.title | escape }}" class="img-fluid rounded shadow-sm"></div>{% endif %}
<div class="col"><h3 class="h4">{% if book.url %}<a href="{{ book.url | relative_url }}">{{ book.title }}</a>{% else %}{{ book.title }}{% endif %}</h3>
<p><strong>{{ book.author }}</strong> · {{ book.reading_status }}{% if book.category %} · {{ book.category }}{% endif %}</p>
{% if book.remarks %}<p>{{ book.remarks }}</p>{% endif %}</div></div>
{% endfor %}
{% endif %}
