---
layout: page
title: Conjecture Archive
permalink: /conjectures/
description: A numbered archive of mathematical conjectures and their progress.
nav: true
nav_order: 3
---

The archive records conjectures together with their formal statements, motivation, computational evidence, partial results, and dated progress. A computational check is evidence, not a proof.

{% assign entries = site.conjectures | sort: "record_id" %}
{% if entries.size == 0 %}
No conjectures have been added yet.
{% else %}
{% for item in entries %}
## [{{ item.record_id }} — {{ item.title }}]({{ item.url | relative_url }})

<small>{{ item.status }}{% if item.date %} · {{ item.date | date: "%d %B %Y" }}{% endif %}</small>
{{ item.summary }}
{% endfor %}
{% endif %}
