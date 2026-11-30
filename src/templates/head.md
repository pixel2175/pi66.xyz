{% document title=page_title lang="en" %}
{% meta name="viewport" content="width=device-width, initial-scale=1" %}
{% meta name="description" content="Pi66 - developer, Linux, retro computing." %}
{% meta name="theme-color" content="#ece3b4" %}

{% meta property="og:title" content=page_title %}
{% meta property="og:description" content="Pi66 - developer, Linux, retro computing." %}
{% meta property="og:image" content="/static/img/sky.webp" %}
{% meta property="og:type" content="website" %}
{% meta property="og:site_name" content=site.name %}
{% meta property="og:url" content=site.home_url %}

{% meta name="twitter:card" content="summary" %}
{% meta name="twitter:title" content=page_title %}
{% meta name="twitter:description" content="Pi66 - developer, Linux, retro computing." %}
{% meta name="twitter:image" content="/static/img/sky.webp" %}

{% style "static/fonts.css" %}
{% style "static/style.css" %}

<header class="top">
<a class="logo" href="{{ site.home_url }}">{{ site.name }}</a>
<nav>
{%- for link in site.nav %}
<a href="{{ link.url }}"{% if link.url == current %} class="on" aria-current="page"{% endif %}>{{ link.title }}</a>
{%- endfor %}
</nav>
</header>
<main>

