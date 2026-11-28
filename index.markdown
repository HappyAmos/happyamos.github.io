---
layout: default
title: Home
---

## Welcome to HappyAmos

This site is built with [Jekyll](https://jekyllrb.com/) using the Hacker theme and hosted on GitHub Pages.

- Learn more on the [About]({{ '/about/' | relative_url }}) page.

{% if site.posts.size > 0 %}
## Posts

<ul>
{% for post in site.posts %}
  <li>
    <span>{{ post.date | date: "%Y-%m-%d" }}</span> &mdash;
    <a href="{{ post.url | relative_url }}">{{ post.title | escape }}</a>
  </li>
{% endfor %}
</ul>
{% endif %}
