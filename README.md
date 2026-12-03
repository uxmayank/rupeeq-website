# RupeeQ Website

The RupeeQ website, built on the coded **DS - Foundations** design system: tokens, text styles, icons and components. The foundation is the same one the [LMS prototype](https://github.com/uxmayank/rupeeq-lms-prototype) uses.

**Live:** https://uxmayank.github.io/rupeeq-website/

## Structure

```
index.html                 Home page: fonts, every stylesheet, page markup
css/
  tokens/                  Design tokens in 3 tiers (see below)
    1-base.css             Tier 1 · raw palette, numbers, font
    2-semantic/            Tier 2 · colour, typography, spacing, shape, elevation, layout
    3-components/          Tier 3 · one file per DS component (button, table, toast …)
    pending.css            Tier 3 tokens the components need that Figma doesn't have yet (hand-written)
  base.css                 Reset + page defaults
  text-styles.css          DS text styles as classes (.h32 … .h16, .b16 … .b10, .l14, .a14, .o12)
  components/              DS components: button, text field, select, checkbox, switch, chip, badge,
                           card, table, tabs, segmented control, accordion, menu, modal, toast, alert,
                           pagination, date picker, filter chip, search field, range slider, icon
  site/                    Website-only layout (header, hero, sections, footer)
js/
  main.js                  Entry point — wires up the components on the page
  components/              Component behaviour (icons, popover, modal, tabs, select, text field,
                           accordion, date picker, toast)
assets/
  images/                  Logo
  icons/                   SVG icons from Figma, painted with currentColor
tokens/
  figma/                   DS - Foundations export (variables + text/effect styles)
  build.mjs                Builds css/tokens/ and css/text-styles.css from the export
deploy.sh                  Commit + push to GitHub Pages
```

## Design tokens

Tokens come from the Figma file **DS - Foundations** and keep its three collections:

| Tier | Figma collection | CSS | Example |
| --- | --- | --- | --- |
| 1 | 1 - Base | `css/tokens/1-base.css` | `--color-purple-600`, `--number-16` |
| 2 | 2 - Semantics | `css/tokens/2-semantic/*.css` | `--color-surface-brand`, `--space-16` |
| 3 | 3 - Components | `css/tokens/3-components/*.css` | `--button-primary-primary-background-default` |

Rules:

- Component and page CSS use tier 3 tokens when one exists, otherwise tier 2. Never tier 1, never raw colours.
- Variable names are the WEB code syntax set on each Figma variable, so Figma Dev Mode shows the same name.
- Generated files are not edited by hand. To re-sync: paste a fresh export into `tokens/figma/*.txt`, run `node tokens/build.mjs` (needs Node.js), then deploy. The script also rewrites the token `<link>` list between the `@tokens` markers in `index.html`.
- A token the DS doesn't have yet goes in `css/tokens/pending.css`, pointing at a tier 2 token. Remove it once it's added to Figma.

## Conventions

- Icons: `<span class="icon" data-icon="bell"></span>` — inlined from `assets/icons/bell.svg`, coloured with CSS `color`.
- Buttons: `.btn .btn--primary | --secondary | --tertiary`, `.btn--sm`, `.btn--block`.
- Text: `.h32` … `.h16` headings, `.b16` … `.b10` body, `.l14` … `.l10` labels; colour helpers `.text-secondary`, `.text-brand`.
- Dropdowns: trigger `data-popover="panel-id"`, panel `<div class="popover" id="panel-id" hidden>`.
- Modals: `data-modal-open="id"` / `data-modal-close`, or `openModal(id)`.

## Run locally

Icons are loaded with `fetch`, so open the site through a web server, not by double-clicking `index.html`. In VS Code, install **Live Server** and click **Go Live**.

## Deploy

```sh
sh deploy.sh "Describe the change"
```

GitHub Pages updates the live link in about a minute.
