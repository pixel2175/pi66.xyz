{% set page_title = about.page_title %}
{% include "head.md" %}

::: section {.intro}

![{{ about.image.alt }}]({{ about.image.src }}){width="{{ about.image.width }}" height="{{ about.image.height }}"}
{.panel .tall}

::: div {.intro-text}

# {{ about.title }}

{{ about.intro }}

:::

:::

## {{ about.languages_title }}

{{ about.languages }}

## {{ about.work_title }}

{{ about.work_intro }}

{% for project in about.work -%}
- **{{ project.name }}**: {{ project.desc }}
{% endfor %}

## {{ about.setup_title }}

{{ about.setup }}

## {{ about.server_title }}

::: div {.server}

{{ about.server }}

![{{ about.end_image.alt }}]({{ about.end_image.src }}){width="{{ about.end_image.width }} !important" height="{{ about.end_image.height }} !important" loading="lazy"}
{.panel .wide}

:::


## {{ about.philosophy_title }}

{% for text in about.philosophy %}
{{ text }}
{% endfor %}

{% include "foot.md" %}
