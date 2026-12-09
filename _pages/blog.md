---
layout: default
permalink: /blog/
title: Blog
nav: true
nav_order: 6
pagination:
  enabled: true
  collection: posts
  permalink: /page/:num/
  per_page: 5
---
<div class="post">
{% for post in paginator.posts %}
<h2><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>
<p>{{ post.description }}</p>
<p class="post-meta">{{ post.date | date: "%B %d, %Y" }}</p>
{% endfor %}
{% include pagination.liquid %}
</div>
