---
layout: page
title: Research
permalink: /research/
description: Selected research projects and working manuscripts.
nav: true
nav_order: 2
---

<p class="research-index-intro">A concise overview of my current mathematical projects. Each entry links to a short summary and, where available, its working manuscript.</p>

<div class="research-project-list">
{% assign sorted_projects = site.projects | sort: "date" | reverse %}
{% for project in sorted_projects %}
  <article class="research-project-card">
    <div class="research-project-meta">
      <span class="research-status">{{ project.status | escape }}</span>
      {% if project.date %}<span>{{ project.date | date: "%d %B %Y" }}</span>{% endif %}
    </div>
    <h2><a href="{{ project.url | relative_url }}">{{ project.title | escape }}</a></h2>
    {% if project.description %}<p>{{ project.description | escape }}</p>{% endif %}
    <a class="research-project-link" href="{{ project.url | relative_url }}">View project <span aria-hidden="true">→</span></a>
  </article>
{% endfor %}
</div>
