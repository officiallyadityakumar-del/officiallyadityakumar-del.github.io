---
layout: page
title: Publications
permalink: /publications/
description: Preprints, submissions, and published work.
nav: true
nav_order: 4
---

This page distinguishes working papers, preprints, submitted manuscripts, and formally published work. A manuscript will only be marked **Published** when publication details have been verified.

{% assign items = site.publications | sort: "date" | reverse %}
{% if items.size == 0 %}
There are no formal publication records listed at present. The current working manuscript is available under [Research]({{ '/research/' | relative_url }}).
{% else %}
{% for item in items %}
## [{{ item.title }}]({{ item.url | relative_url }})

<small>{{ item.status }}{% if item.date %} · {{ item.date | date: "%d %B %Y" }}{% endif %}</small>
{% if item.authors %}**{{ item.authors }}**{% endif %}
{{ item.abstract }}
{% if item.remarks %}{{ item.remarks }}{% endif %}
{% if item.doi %}[DOI: {{ item.doi }}](https://doi.org/{{ item.doi }}){% endif %}
{% if item.pdf_file %}[PDF]({{ item.pdf_file | relative_url }}){% endif %}
{% endfor %}
{% endif %}
