# css

The base stylesheet and fonts: the one look every house overrides (D37).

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

**Building and identity.** From `kruxia-production` beside this repository:

```sh
just standard     # css-build base.scss -> base.css; css-hash --write; then the grammar
```

`pubstandard css-build` compiles with `grass` (a Rust implementation of Sass that tracks dart-sass) and keeps the source's version comment as the first line (`/* bps-base.css 0.2.0 2026-11-02 */`). `pubstandard css-hash --write` records each stylesheet's SHA-256 and version comment in the profile's `stylesheets` block; no one types a hash. `pubstandard css-selectors` lists any selector no vocabulary entry reaches (there are none) and the entries no rule styles. `kruxia-production`'s tests fail when `base.css`, the hashes or the selectors drift from their sources. The compiled `base.css` is committed and complete as it stands; compiling it from the SCSS is how Kruxia maintains it (D44).

**A house's stylesheet.** A house writes its own entry, `profiles/<house>/css/house.scss`, whose settings partial configures `base/_settings.scss` (`@forward "…/css/base/settings" with (…)`) before it `@use`s the base's partials and then its own; the compiled `house.css` is complete, so a book links it alone. `just standard` compiles each house's sheet (`pubstandard css-build <profile>`, the paths from `pubstandard::house::Paths`) and records its hashes. Book Production Press's is the example (`profiles/book-production-press/README.md`, "The house's look").

A title may carry its own stylesheet over the house's; a profile allows one additional vendor stylesheet. Both are plain CSS.
