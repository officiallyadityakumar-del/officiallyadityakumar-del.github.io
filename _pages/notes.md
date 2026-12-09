---
layout: page
title: Mathematical Notes
permalink: /notes/
description: Working derivations, mathematical explorations, and short notes.
nav: true
nav_order: 5
---

A collection of mathematical derivations and exploratory notes. Notes are working documents; a statement here should not be read as a proved result unless the entry says so.

{% assign items = site.notes | sort: "date" | reverse %}
{% if items.size == 0 %}
No notes have been published yet.
{% else %}
{% for item in items %}
## [{{ item.title }}]({{ item.url | relative_url }})

<small>{% if item.date %}{{ item.date | date: "%d %B %Y" }}{% endif %} {% if item.topic %}· {{ item.topic }}{% endif %}</small>
{{ item.summary }}
{% endfor %}
{% endif %}
