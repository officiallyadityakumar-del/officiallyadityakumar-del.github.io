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
{% assign posts = paginator.posts %}
{% if posts == nil or posts.size == 0 %}
{% assign posts = site.posts %}
{% endif %}
{% if posts.size == 0 %}
<p>There are no blog posts yet. New writing will appear here as it is published.</p>
{% else %}
{% for post in posts %}
<h2><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h2>
<p>{{ post.description }}</p>
<p class="post-meta">{{ post.date | date: "%B %d, %Y" }}</p>
{% endfor %}
{% if paginator and paginator.total_pages > 1 %}
{% include pagination.liquid %}
{% endif %}
{% endif %}
</div>
