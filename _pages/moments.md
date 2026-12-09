---
layout: page
title: Moments
permalink: /moments/
description: A curated selection of photographs.
nav: false
nav_order: 8
---

Only photographs deliberately selected for public display appear here. Private uploads and unreviewed images are not shown.

{% assign moments = site.moments | where: "public", true | sort: "date" | reverse %}
{% if moments.size == 0 %}
The public gallery is being curated. Selected photographs will appear here.
{% else %}
<div class="row row-cols-1 row-cols-md-2 g-4">
{% for moment in moments %}
<div class="col"><div class="card h-100">
{% if moment.image %}<img src="{{ moment.image | relative_url }}" class="card-img-top" alt="{{ moment.caption | escape }}">{% endif %}
<div class="card-body"><h3 class="card-title">{{ moment.title }}</h3><p class="card-text">{{ moment.caption }}</p>
{% if moment.album %}<small>{{ moment.album }}</small>{% endif %}
{% if moment.date %}<small>{{ moment.date | date: "%d %B %Y" }}</small>{% endif %}
</div></div></div>
{% endfor %}
</div>
{% endif %}
