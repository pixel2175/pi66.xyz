
# {{ gaza.title }}

{{ gaza.intro }}

## {{ gaza.facts_title }}

{% for fact in gaza.facts -%}
- **{{ fact.name }}:** {{ fact.desc }}
{% endfor %}

## {{ gaza.freedom_title }}

{{ gaza.freedom }}

> {{ gaza.quote }}

## {{ gaza.links_title }}

{% for link in gaza.links -%}
- [{{ link.title }}]({{ link.url }}): {{ link.desc }}
{% endfor %}

