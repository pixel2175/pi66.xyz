
::: section {.hero}

::: div {.potato}

# {{ home.title }}

{{ home.lead }}
{.lead}

{% for button in home.buttons %}[{{ button.title }}]({{ button.url }}){class="{{ button.class }}"} {% endfor %}
{.links}

:::

![{{ home.image.alt }}]({{ home.image.src }}){width="{{ home.image.width }}" height="{{ home.image.height }}"}
{.panel .hero-img}

:::

## {{ home.projects_title }}

{% for project in home.projects -%}
- [**{{ project.name }}** {{ project.desc }}]({{ project.url }})
{% endfor %}
{.cards}

## {{ home.skills_title }}

{% for skill in home.skills -%}
- {{ skill }}
{% endfor %}
{.tags}

::: div {.js-only}

## Latest commits

Loading commits...
{id="gh-latest"}

[Show more](https://git.pi66.xyz/commits){.btn}

:::

{% head "<noscript><style>.js-only { display: none; }</style></noscript>" %}
{% script "static/js/latest-commits.js" %}


## {{ home.contacts_title }}

::: div tight {.contact .panel}

{% for contact in home.contacts -%}
- **{{ contact.name }}** {% if contact.url %}[{{ contact.handle }}]({{ contact.url }}){% else %}{{ contact.handle }}{% endif %}
{% endfor %}
![]({{ home.contacts_image.src }}){width="{{ home.contacts_image.width }}" height="{{ home.contacts_image.height }}" loading="lazy"}

:::

## {{ home.thanks_title }}

::: div tight {.thanks  .panel}

{% for user in home.thanks -%}
- [**{{ user.name }}**]({{user.url}}): {{ user.message }}
{% endfor %}

