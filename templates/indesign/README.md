# templates/indesign

The base's InDesign style manifest. An InDesign template is made by hand in InDesign: its file cannot be written as data, and its design is a designer's. What is generated here is what a template must hold, from the profile, so that a template is built to the profile and checked against it rather than maintained beside it.

| File | Written | What it is |
|---|---|---|
| `manifest.yaml` | generated | every InDesign style the base profile implies, by kind: paragraph, character, table, cell and object styles, and the named lists that numbered paragraph styles refer to. Each style has the style it is based on (`docs/profile-format.md` §5.1), whether it is a base style, the entries it carries and, for a list's level, its level and numbering |
| `styles.md` | generated | the same list for the person who builds a template: the base styles to design first, then each kind, each style with what it is for |
| `bps-base.indt`, `bps-base.idml` | by hand | the base template and its copy saved as IDML. Not yet made |

Both generated files name the profile they come from, and the next release regenerates them. A house's are under its own profile, `profiles/<house>/templates/indesign/`, with its template beside them.

## What a template must hold

- **Every style of the manifest, by name and kind, at the root of its panel.** An exported document applies each style by name and names it at the root, so a style kept in a style group is not found, and InDesign makes a new, undesigned style of that name when the document is placed.
- **The based-on hierarchy.** Every paragraph style is a base style of the profile or is based on one (`docs/profile-format.md` §5.1): `Chapter Title` on `Title`, `Box Title` on `Section Title`, `Copyright Notice` on `Copyright Text`, `Figure Credits` on `Source`. The hierarchy is about appearance, a style under the style it most looks like, and is the Word template's (`docs/word-style-hierarchy.md`). So the template's design begins with its base styles, and every other style follows the one it is based on until the design gives it something of its own. A base style with no base of its own is based on `[No Paragraph Style]`, as most are. Character styles are based on `[None]`, a table style on `[No Table Style]`, cell and object styles on `[None]`.
- **Lists in the styles.** A list's level is a paragraph style that carries its bullet or its numbering, so that no number is typed; a numbered level refers to the named list the manifest gives (Type, Bulleted and Numbered Lists, Define Lists). A style that is no level and is based on one (`TOC Front` on `TOC Level 1`, `Index Letter` on `Index Entry 1`) is given no list of its own (Bullets and Numbering, List Type: None), so that it has the level's look and not its place in the list.
- **The names are the profile's, and some differ from Word's.** Where Word has a style of its own for what a style is, the Word template has Word's name and this one keeps the name the profile composes: `TOC Level 1` and `TOC Level 2` (Word's `TOC 1` and `TOC 2`), `Index Entry 1` to `Index Entry 4` (`Index 1` to `Index 4`) and `Index Letter` (`Index Heading`). The manifest has each under its name here. An entry of a list of illustrations, tables, audio or video is in `Table of Figures`, which has that name in both: one style for the four lists, with no bullet and no numbering. It is new on 3 December 2026; such an entry was set as an item of the unnumbered list, in `List Unnumbered 1`, a list the base no longer has (it left on that day too, and `List 1` to `List 3`, the plain list, is the base's list with no marker).
- **The break styles.** `ForceNextPage`, `ForceOddPage` and `ForceEvenPage` are the styles of an empty paragraph that forces a break: each makes its break by its "Start Paragraph" setting.

A template has styles of its own beside these, a running head's and a folio's among them, and may: they are listed by a check and are no fault.

## The check

A template is checked from its copy saved as IDML (File, Save As, InDesign Markup), since the template's own file is InDesign's binary form. The check reports:

| | |
|---|---|
| a style of the manifest the template lacks | the template fails |
| a style based on something other than the manifest says | reported; the template does not fail |
| a style of the template that no entry of the profile uses | listed; the template does not fail |
