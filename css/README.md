# css

The base stylesheet and fonts: the one look every house overrides.

| File | Written | What it is |
|---|---|---|
| `base.scss` | by hand | the entry: the version comment on its first line, then one `@use` per feature |
| `base/_settings.scss` | by hand | the type scale, the measure, the font stacks, the rule; every value `!default`, so a house's settings partial can configure it |
| `base/_mixins.scss` | by hand | the recurring patterns: full out, heading, caption, note text, set apart |
| `base/_frame.scss`, `_headings.scss`, `_box.scss`, `_figure.scss`, `_table.scss`, `_notes.scss`, `_lists.scss`, `_index.scss` | by hand | one partial per feature, its selectors nesting the way the class rule does (`aside.box > p.text-first`) |
| `base.css` | compiled | what a package carries and the profile hashes: plain CSS, no native nesting, no media queries |
| `fonts.css` | by hand | the `@font-face` declarations, separate so a house may drop them |
| `fonts/` | | Source Serif 4 and Source Sans 3 (Adobe, SIL Open Font License 1.1), regular, italic, bold and bold italic, as WOFF2, with their licence files |

**Rules for the stylesheet.** Sizes in `em` from the reading system's own root size; no media queries, which reading systems ignore or misapply; no backgrounds or fixed colours, so a reader's dark or sepia theme stays readable (rules use `currentColor`); nothing beyond what the DAISY Knowledge Base lists as safe for reading systems. A heading's selector names its class, not its element, because the element is the depth.

**Building and identity.** `base.css` is compiled from `base.scss` by a Sass compiler (dart-sass, or an implementation that tracks it) in the expanded style, with the source's version comment kept as its first line (`/* bps-base.css 0.2.0 2026-11-02 */`); with dart-sass, `sass --no-source-map --style=expanded base.scss base.css`. The profile's `stylesheets` block records each stylesheet's SHA-256 (`sha256sum base.css`, or `shasum -a 256`) and its version comment, and the audit compares them with the file a package carries; no one types a hash. Every selector of `base.css` reaches a vocabulary entry. The compiled `base.css` is committed and complete as it stands, and each base release recompiles it and re-records its hash.

**A house's stylesheet.** A house writes its own entry, `profiles/<house>/css/house.scss`, whose settings partial configures `base/_settings.scss` (`@forward "…/css/base/settings" with (…)`) before it `@use`s the base's partials and then its own; the compiled `house.css` is complete, so a book links it alone. A Sass compiler compiles it (`sass profiles/<house>/css/house.scss profiles/<house>/css/house.css`), and the house profile records the compiled file's SHA-256 and version comment in its `stylesheets`, as the base's does. A house's stylesheet has no selector that reaches no entry of its resolved profile, so where a house has switched entries off, the rules the base's partials hold for them are left out of the compiled file: the standard's own build does so when it compiles a profile's stylesheet, and a house that compiles by another means removes them, or `@use`s only the partials of what it keeps. Book Production Press's is the example (`profiles/book-production-press/README.md`, "The house's look").

**A caption's title.** A caption is the paragraphs of its `figcaption`, and its title is the `span.title` at the head of the first, after the label and the number. The base runs the title in, in bold at the caption's own size (`base/_figure.scss`). A house that sets it on a line of its own writes one rule in its own partial, `figcaption.caption span.title { display: block; }`, and changes nothing else: the manuscript, the markup and the lists are the same.

A title may carry its own stylesheet over the house's; a profile allows one additional vendor stylesheet. Both are plain CSS.
