{% document title=page_title lang="en" %}
{% meta charset="utf-8" %}
{% meta name="viewport" content="width=device-width, initial-scale=1" %}

{% meta property="og:image" content="/static/img/keiko-stickers/1.webp" %}
{% meta name="description" content="Pi66 - developer, Linux, retro computing." %}
{% meta name="theme-color" content="#ff8fcf" %}
{% style "static/css/fonts.css" %}
{% style "static/css/style.css" %}
{% style "static/css/tailwind.css" %}
{% script "static/js/theme.js" %}
{% script "static/js/commits.js" %}

<script>try{var t=localStorage.getItem("theme");if(t)document.documentElement.dataset.theme=t}catch(e){}</script>


::::::::::::: div { class="parent lg:flex! lg:!flex-row lg:!justify-center lg:!items-stretch lg:!gap-0" }

:::::::::::: div { class=" side flex-1" }

{% include "left-side.md" %}

::::::::::::

::::::::: div tight {id="box" class="lg:!mx-0 lg:!min-w-0 z-999"}

<button class="absolute min-[560px]:!hidden" id="theme" type="button" title="Switch theme (T)" aria-label="Switch theme"><svg class="moon" viewBox="0 0 24 24" width="16" height="16" fill="currentColor" aria-hidden="true"><path d="M21 14.5A9 9 0 0 1 9.5 3a9 9 0 1 0 11.5 11.5z"/></svg><svg class="sun" viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" aria-hidden="true"><circle cx="12" cy="12" r="4.5" fill="currentColor"/><path d="M12 2v3M12 19v3M2 12h3M19 12h3M4.9 4.9l2.1 2.1M17 17l2.1 2.1M4.9 19.1L7 17M17 7l2.1-2.1"/></svg></button>

::::::: header {class="top "}

::: div tight {.flex .justify-around .items-center .mx-12}

::: div tight { class="group !hidden min-[560px]:!block s l" }

{{ keiko_hover() }}

:::

![Keiko down num-1](/static/img/keiko-stickers/1.webp)
{ .s .r .py-5 width="140" height="180"}

:::

# [Pi66.xyz](index.html) {.logo .pb-3}

I really don't know what to write when it comes to an introduction, because i suck at writing tbh
:::::::

::::::: nav {class="nav pb-3"}

<button class="!hidden min-[560px]:!grid" id="theme" type="button" title="Switch theme (T)" aria-label="Switch theme"><svg class="moon" viewBox="0 0 24 24" width="16" height="16" fill="currentColor" aria-hidden="true"><path d="M21 14.5A9 9 0 0 1 9.5 3a9 9 0 1 0 11.5 11.5z"/></svg><svg class="sun" viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" aria-hidden="true"><circle cx="12" cy="12" r="4.5" fill="currentColor"/><path d="M12 2v3M12 19v3M2 12h3M19 12h3M4.9 4.9l2.1 2.1M17 17l2.1 2.1M4.9 19.1L7 17M17 7l2.1-2.1"/></svg></button>

{% for link in site.nav -%}
- [{{ link.title }}]({{ link.url }})
{% endfor %}


:::::::

::::::: main {.page }
