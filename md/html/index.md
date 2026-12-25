:::: section {.sec}

## Welcome

::: div {id="keiko" class="keiko" }

<span class="group relative inline-block">

![Keiko num-9](/static/img/keiko-stickers/9.webp){ class="block transition-opacity duration-300" }
![Keiko num-9 smiling](/static/img/keiko-stickers/9-hover.webp){ class="absolute inset-0 opacity-0 transition-opacity duration-500 group-hover:!opacity-100" }

</span>

:::

hi, i'm Pixel.

i like computers, linux, coding and listening to ado. i spend most of my time messing with stuff on my pc and maintaining my own server :p

[see more](/about.html)
::::

::::: section {.sec}

## Projects

:::: div { class="flex items-center justify-between gap-4" }

::: div { class="flex-1 min-w-0" }

- [**Merodi**](https://github.com/pixel2175/merodi): a markdown-based static site generator. it builds this site.
- [**Walrs**](https://github.com/pixel2175/walrs): colorscheme generator from your wallpaper.
- [**Lumen**](https://github.com/pixel2175/lumen): Universal brightness controller.
- [**Sta**](https://github.com/pixel2175/sta): minimal and simple status monitoring app.

:::

::: div { class="ha-chan !static !float-none !m-0 w-32 shrink-0 [&_p]:!m-0" }

![Ha-chan](/static/img/ha-chan.webp){ class="block !w-full !h-auto" }

:::

::::

:::::

:::: section {.sec}

## Skills

- C
- Go
- Rust
- Python
- Lua
- Ts/Js
- Linux
- Docker
- ...
{.tags}

::::

:::: section {.sec}

## Latest commits

Loading commits...
{id="commits"}

::::

:::: section {.sec}

## Contact

![Keiko slumped on a folding chair](/static/img/keiko-stickers/2.webp)
{.pic .w-20 }

{% for contact in site.contacts -%}
- **{{ contact.name }}** {% if contact.url %}[{{ contact.handle }}]({{ contact.url }}){% else %}{{ contact.handle }}{% endif %}
{% endfor %}

::::

:::: section {.sec class="!mb-4" }

## Special thanks

{% for user in site.thanks -%}
- [**{{ user.name }}**]({{ user.url }}): {{ user.message }}
{% endfor %}

::::

