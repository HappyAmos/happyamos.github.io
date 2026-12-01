---
layout: default
title: Home
---

## Welcome

This page is pretty much just a placeholder. If you're looking for my projects:

| --- | --- | --- |
| Repository | GitHub Link | Documentation |
| BashMenu-rs | [https://github.com/HappyAmos/bashmenu-rs](https://github.com/HappyAmos/bashmenu-rs) | [https://happyamos.github.io/bashmenu-rs](https://happyamos.github.io/bashmenu-rs) |
| KCChase | [https://github.com/HappyAmos/kcchase](https://github.com/HappyAmos/kcchase) | [Pending] (https://github.com/HappyAmos/kcchase)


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



This site is built with [Jekyll](https://jekyllrb.com/) using the Midnight theme and hosted on GitHub Pages.
- Learn more on the [About]({{ '/about/' | relative_url }}) page.
