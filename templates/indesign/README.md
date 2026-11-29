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
- **The based-on chain.** Every paragraph style is based on a base style of the profile: `Chapter Title` on `Title`, `Box Text First` on `Text First`, `Figure Caption` on `Caption`, and a style whose role has no base style on `Text`. So the template's working design is the design of its base styles, and every other style follows the one it is based on until the design gives it something of its own. A base style with no base of its own is based on `[No Paragraph Style]`. Character styles are based on `[None]`, a table style on `[No Table Style]`, cell and object styles on `[None]`.
- **Lists in the styles.** A list's level is a paragraph style that carries its bullet or its numbering, so that no number is typed; a numbered level refers to the named list the manifest gives (Type, Bulleted and Numbered Lists, Define Lists).
- **The break styles.** `ForceNextPage`, `ForceOddPage` and `ForceEvenPage` are the styles of an empty paragraph that forces a break: each makes its break by its "Start Paragraph" setting.

A template has styles of its own beside these, a running head's and a folio's among them, and may: they are listed by a check and are no fault.

## The check

A template is checked from its copy saved as IDML (File, Save As, InDesign Markup), since the template's own file is InDesign's binary form. The check reports:

| | |
|---|---|
| a style of the manifest the template lacks | the template fails |
| a style based on something other than the manifest says | reported; the template does not fail |
| a style of the template that no entry of the profile uses | listed; the template does not fail |
