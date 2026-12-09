---
layout: page
title: Research
permalink: /research/
description: Research projects and working manuscripts.
nav: true
nav_order: 2
---

{% assign sorted_projects = site.projects | sort: "date" | reverse %}
{% for project in sorted_projects %}
## [{{ project.title }}]({{ project.url | relative_url }})

<small>{{ project.status }}{% if project.date %} · {{ project.date | date: "%d %B %Y" }}{% endif %}</small>
{{ project.description }}
{% endfor %}
