# Base profile changelog

## 0.2.0 (unreleased, M1)

The whole vocabulary of `vocabulary.md` (in `kruxia-production/docs/knowledge/`): 201 entries covering the frame, front matter, body and back matter sections, boxed matter, block content, lists, figures and tables, inline content and the reference scheme for numerically indexed content (D31), with no scheme named.

- **Spelled by the class rule.** A paragraph's class is its style's role and modifier, hyphenated, and its feature is the enclosing section's class (`aside.box > p.text-first` is `Box Text First`). A section's style is the paragraph style that opens it and its heading carries that style's class (`section.chapter > h1.title` is `Chapter Title`); its section code is the entry's name. Spellings that change from the knowledge document's tables: `title-page`, `half-title`, `series-page`, `front-matter`, `back-matter` (the section classes equal their features), `note-reference` (from the style `Note Reference`), `figure > figcaption > p.caption`, index entries as `li.entry-1` to `li.entry-4`, contents items as `li.level-1`, `li.level-2`, `li.part`, `li.front`, `li.back`.
- **Assertions.** Eleven profile-level and eight entry assertions carry the document-level principles with their check-catalogue ids and public citations: section labelling, heading sequence, one heading per section and `header` only when needed, unique boxed-matter labels, document and run language, direction, non-nesting styled spans, prohibited attributes, whitespace paragraphs, image alternatives, header-cell scope, cross-reference targets, note references and backlinks, figure, long-description, table caption and table wrapper shape. XPath binds `h` to XHTML, `epub`, `bps` and `m` (MathML).
- **Conditions.** The medium facet (`print`, `digital`) and the target facet (`kindle`, `adobe`, `nook`, `kobo`, `app`) of `extensions.md` §3.1; the edition facet is house-defined.
- **Profile principles.** The profile validator in `pubprofile` now enforces the vocabulary principles that are properties of the profile (no heading elements as entries, the class rule, one-to-one style mapping, constraints naming entries, non-nesting styled spans); see `docs/profile-format.md` §3.7.
- **Base parameters** of the 0.1.0 draft are gone (as the format decided in M0): the content-document unit is the EPUB target's, the override policy is `audit.overrides`, heading behaviour in boxes is `structure.headings`.
- The Word template path is `templates/word/bps-base.dotx` (M1-S06).
- **Stylesheets** (M1-S04): `css/base.css`, compiled from `css/base.scss` and its eight feature partials, and `css/fonts.css` with Source Serif 4 and Source Sans 3 (OFL), each recorded in `stylesheets` with its SHA-256 and version comment by `pubstandard css-hash --write`. The profile format gains the `fonts` slot.

The resolved profile's content address is pinned by `pubprofile`'s `tests/base.rs`.

## 0.1.0 (unreleased, M0)

First draft: sixteen vocabulary entries covering parts, chapters, sections, front and back matter, body text, extracts, boxed matter, figures and tables, notes, emphasis and the print page marker; the metadata policy from EPUB 3.3 and EPUB Accessibility 1.1 with citations; the `print` and `digital` conditions; base parameters. Stylesheet and template hashes are placeholders until M1 produces the files.
