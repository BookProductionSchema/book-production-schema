<!-- Generated from book-production-press 0.2.0 and the standard's `docs/profile-format.md`; regenerate, do not edit. -->

# The profile format

*The grammar of a Book Production Schema profile document: what a profile is, every field it may carry, how a house profile layers on the base, and how a profile is validated and identified. This is the narrative reference, checked by hand against the field-by-field reference, [`profile-fields.md`](profile-fields.md), at each base release. The profile's JSON Schema, [`profiles/profile.schema.json`] (`../profiles/profile.schema.json` in the standard), states every field and its type exactly; where this document and the schema differ, the schema is right and this document is corrected.*

## 1. What a profile is

A profile is one YAML data file (or JSON, which is equivalent) that states a house's vocabulary and its meaning, the metadata policy, the stylesheets and templates by identity, the rendering targets and the conditions vocabulary. The base profile, `profiles/base/base.yaml`, is the standard's own. A house profile `extends` the base and changes only what the house needs; an imprint extends a group core the same way.

A profile does not try to be the grammar. The grammar (RELAX NG with Schematron) owns what may contain what; the profile owns the vocabulary and its meaning, and the grammar's class-choice lists follow from it, so a class is added in one place.

A profile is content-addressed: its identity is the SHA-256 of the RFC 8785 canonical JSON of the *resolved* profile (every ancestor merged in). Two profiles that resolve to the same content have the same hash, whether written in YAML or JSON, and whatever the key order. A house pins its parent by that hash at release and by path during development.

Keyed lists follow one rule: a thing has a `name` (an entry, a target, a condition, a profile), used as a name in a section code, a style group or the editorial guide; a rule has an `id` (a metadata rule, an assertion, a check), cited by every finding it produces. Assertion ids and check ids share one space, since both appear on findings.

Every field is listed below. Unknown fields are an error, not a warning: an unknown key at any level is refused, so a misspelt key is caught when the profile is read, with its line and column.

This document specifies the profile and what follows from it: what follows from a profile (a grammar, a Schematron, templates, a stylesheet partial, documents), whether a house makes them by hand or by tool, what the canonical XML made from a manuscript under it contains, and what is checked against it. It never says how. Conformance is of the artefact, never of the means: a grammar or a Schematron written by hand that says what the profile says conforms as fully as one a tool wrote, and adopting the standard commits a house to no toolchain.

## 2. The top level

```yaml
name: book-production-press          # required: the profile's name; `bps-base` for the base
version: 0.1.0                   # required: a version string (semantic version for the base)
extends: { path: ../base/base.yaml }   # optional: the parent, by path, by hash, or both (§8)
description: …                   # optional
vocabulary: [ … ]                # §3
metadata_policy: { … }           # §4
grammar: { … }                   # §5: a house's own grammar file
stylesheets: { … }               # §5
templates: { … }                 # §5
targets: [ … ]                   # §6
generated: { … }                 # §6.1: the words of generated labels, the contents' shape, the index's style
specimen: { … }                  # §6.2: the form of the profile's specimen, full or plain
conditions: [ … ]                # §6
value_sets: { … }                # §6: named sets of attribute values, each with its citation
namespaces: { … }                # §5: prefix to namespace, for the grammar, the vocabulary and the assertions
layers: [ … ]                    # §8: fragments applied between the parent and this profile (a certifier's rules)
assertions: [ … ]                   # §3.7: assertions with their own context
vocabulary_patches: [ … ]        # §8: field-level changes to the parent's entries, by name
metadata_patches: [ … ]          # §8: field-level changes to the parent's metadata rules, by id
audit: { … }                     # §9: the checks implemented in code, and how findings are judged
check_patches: [ … ]             # §8: field-level changes to the parent's checks, by id
```

Every section other than `name` and `version` may be omitted; an omitted section means "as the parent says", or empty for the base.

## 3. The vocabulary

The `vocabulary` is the set of content elements that can occur in the profile's content documents. One vocabulary entry is one type of content element, with the definition needed to communicate that element's meaning, its structure and semantics, and carry that element throughout the book production process.

```yaml
- name: figure                               
  kind: object                              # required: paragraph | character | heading | section | group | list | table | cell | object (§3.2)
  description: A figure with its caption.   # plain language
  within: null                              # the container this entry occurs inside, by entry name (§3.1, §3.3)
  style: { feature: Figure }                # §3.1: on a container, the feature's name as Word and InDesign spell it
  xhtml:                                    # §3.3: the element and the attributes it carries
    element: figure                         #   required, except on a heading: the element in the canonical XHTML
    class: figure                           #   an attribute: its exact value
    epub:type: null                         #   an attribute: its exact value, a list of allowed values, or true (present, any value)
    role: null
    labelled: false                         #   aria-label or aria-labelledby, resolving inside the element
  structure:                                # §3.4: where it's included and what it contains
    allowed: [image, figure-caption]
    required: [figure-caption]
    nav: loi
  severity: failure                         # §3.6: severity of a rule violation in the audit: notice | warning | failure
  assertions: [ ]                           # §3.7: Schematron assertions with this entry as their context
  disabled: false                           # set `true` to remove a base element from the house schema
- name: figure-caption
  kind: paragraph
  within: figure                            # occurs inside the figure; spelled Figure Caption, selected as figure.figure figcaption.caption; each paragraph in the style is a p in it
  xhtml: { element: figcaption, class: caption }
  style: { role: Caption }                  # §3.1: on a member, the role and modifier of its style name; a heading's outline level
  levels: [ ]                               # §3.5: a list's numbering and Word styles by depth
```

- `name` and `kind` are required. 
- `xhtml.element` occurs on every entry but a `heading`; heading elements (`h1`..`h9`) are derived from the document hierarchy. 
- `within` names the container, a `section`, a `group` or an `object`, that the entry occurs inside; an entry with no `within` occurs anywhere.
- A container's `style` holds only `feature`, the name under which the styles of everything within it are spelled; it has no style of its own, since a container is structure. A member's `style` holds `role` and `modifier`, and a `heading`'s its `outline_level`.

### 3.1 The style name

A style name is held as three parts, **feature**, **role** and **modifier**, and the three are not stated in one place. The `feature` is stated on the feature entry (a box, a case study, a figure), as `style.feature`, spelled as Word and InDesign spell it. Entries that occur only within that feature specify `within` by name; their `style` specifies `role` (Title, Body, Caption) and `modifier` (First, Continued). Body text has no single feature that it occurs `within` — it can occur anywhere. Each carrier's spelling is composed from the parts, and a profile states the parts, never a spelled name. The Word and InDesign style name is the container's feature, then the member's role and modifier, joined by spaces. The XHTML class is the role and the modifier only, each lower-cased and its spaces made hyphens, joined by a hyphen; the feature is not in it, because in the XHTML the feature is the container element itself. A house that marks its features by codes rather than by composed style names (§3.2) gives its containers no `feature`, and the Word name is then the role and modifier alone.

| Member's `within` and `style` | Container's `style.feature` | Word and InDesign style name* | XHTML class |
|---|---|---|---|
| `{ role: Body }` | none | `Body` | `body` |
| `{ role: Body, modifier: First }` | none | `Body First` | `body-first` |
| `within: figure`, `{ role: Caption }` | `Figure` | `Figure Caption` | `caption` |
| `within: box`, `{ role: Text, modifier: First }` | `Box` | `Box Text First` | `text-first` |

\* The Word and Indesign style name values are expressed as _composed style names_. See below, "Marking a feature in a Word manuscript," for an alternate way of marking feature elements in Word.

In XHTML and CSS the feature is not repeated on every paragraph: the paragraph carries role and modifier only, and the selector is the container's element and class, then the member's (§3.3), so `Box Text First` is `aside.box p.text-first` and the stylesheet nests.

Only `role` is required of a member's style, and only `feature` is allowed in a container's.

**A different name in one carrier.** A house whose InDesign styles are not named as its Word styles are, which is common where the two templates grew up apart, states the spelling that differs on the style: `word` or `indesign`, each an exact name that replaces the composed spelling in that carrier alone, with the other carrier still composed. `style: { role: Text, indesign: body }` is `Text` in Word and `body` in InDesign; a list level's style may carry the same. The override is the whole name, so a house whose feature prefix differs in InDesign writes it on each member that differs. Both may be stated on one style, where a member that is within no container has a name its parts do not compose: the base's definition list is a `list` and so no container (§3.2), and its term and its definition, paragraphs of the running text, state `style: { role: Term, word: List Term, indesign: List Term }` and `style: { role: Definition, word: List Definition, indesign: List Definition }`, so that each has its role's class (`dt.term`, `dd.definition`) under the list's name in both carriers, beside a glossary's `Glossary Term` and `Glossary Definition`, which are composed and follow them (§5.1). A member within a container states both where the composed name would say the same thing twice: the half-title page's heading is `style: { role: Title, outline_level: 2, word: Half Title, indesign: Half Title }`, named for its page where its parts would compose `Half Title Title`, and it keeps its role's class (`h1.title`) and its role's base style (`Title`). A style states a name for Word alone where Word has a style of its own for what the style is: the base's index entries are `style: { role: Entry, modifier: '1', word: Index 1 }` to `Index 4`, Word's own index styles in Word and `Index Entry 1` to `Index Entry 4` in InDesign, its index's letter is `word: Index Heading` and `Index Letter`, and the two levels of its contents are Word's `TOC 1` and `TOC 2`, `TOC Level 1` and `TOC Level 2` in InDesign. An index or a contents that Word generates for a draft wears those styles, so the one a manuscript shows and Word's own are designed once. One style may also be the style of several lists' items, each list within a section of its own: each of the base's four lists of a book's figures, tables, recordings and videos has a list entry within it, whose one level states `style: { role: Entry, word: Table of Figures, indesign: Table of Figures }`, Word's own style for an entry of such a list, in both carriers. A template has such a style once, and a paragraph in it is an item of the list whose section it stands in; where it stands in none of them the style names no entry at that place. The invariants then hold per carrier: names are unique within a container in Word and, separately, in InDesign (§3.8); each template is checked against the profile's names for its own carrier; and the return path from InDesign maps a style back to its entry by the InDesign name. A house that works in one tool only still has both spellings composed and loses nothing. A `heading` entry's style is the heading's paragraph style: `Chapter Title` is the style of `chapter-title`, the heading entry within `chapter`, and it is what opens the chapter in a manuscript. For a `list` the style is the list style (Word's numbering style, InDesign's named list), and each level's paragraph style is in `levels` (§3.5). A `section`, a `group` and an `object` have no style of their own, only the feature their members' styles are spelled under: a section is opened by its heading's style, its code or a break (§3.2), and a caption is a `paragraph` entry within its object (`figure-caption`, spelled `Figure Caption` from the figure's feature). A caption's entry is the `figcaption`, and what a manuscript styles with its style is a paragraph of the caption: each such paragraph is a `p` in the `figcaption`, and consecutive paragraphs in the style are the paragraphs of the one caption, so a caption may run to more than one. A caption's title is a `character` entry marked inside it: the base's title proper, `span.title`, states `style: { role: Title, word: Caption Title, indesign: Caption Title }`, named whole in both carriers since its role is the name of a paragraph style. The same element stands beside the number in a numbered title, where it is generated and is set in the heading's own style, so the character style is written and read in a caption alone. (A house that does not adopt the three-part naming writes the whole style name in `role`, gives its containers no feature, and leaves `within` to the selector; the composed spellings are the same, and only the grouping of styles by feature is lost.)

**A cell's and an object's style in InDesign.** Two kinds have a style in InDesign and none in Word (§3.2): a `cell`, whose style is a cell style, and an `object`, whose style is the object style of the frame it is placed in. Neither has a composed name, so each states the name of its InDesign style whole, in `indesign`: the base's `header-cell` states `style: { indesign: Header Cell }` and its `image` `style: { indesign: Image }`. A cell's `style` holds `indesign` and nothing else. An object's may hold `feature` beside it, for the entries that are `within` the object, whose paragraph styles are spelled under the feature as before. An object that states no `indesign` has no object style: a figure, which in a flowed story is its paragraphs, states none in the base, and its image states its own. A table's style is its `table` entry's, composed as any member's is. A house whose template names these styles otherwise patches the one field (`vocabulary_patches: [{ name: image, style: { indesign: Picture Frame } }]`).

**`based_on`.** A paragraph's, a heading's or a list level's style may state `based_on`: the base style it is built on in the templates, by the name `templates.base_styles` gives it (§5.1). A style states one where it follows a base style that its role does not name: a notice on the copyright page follows that page's text (`{ role: Notice, based_on: Copyright Text }`), a title inside a section follows `Section Title` (`{ role: Title, outline_level: 8, based_on: Section Title }`), and a numbered list's levels follow the plain list's (`{ role: List Number, modifier: '1', based_on: List 1 }`). A style that states none is based on the base style its role names, where there is one, and otherwise on the profile's default (§5.1). It says nothing of the XHTML, and no class is made from it.

**`outline_level`.** A `heading` entry's style carries `outline_level`, 1 to 9, and must: it is the outline level the Word template sets on the heading's paragraph style, and the one fact by which a manuscript's sections are nested in the canonical XML when nothing else marks them. It is an attribute of the Word style, not of the XHTML, where depth is nesting (§3.4), and the two are decoupled by design: which heading an editor uses is an editorial choice (for example, Head A then Head C in one section, because the Head Cs of two sections are parallel). 

Nesting follows from the outline levels in sequence. The nesting rule: a heading of outline level *B* opens a new subsection at depth *N + 1* below the preceding section whose heading's outline level *N* is less than *B*, and it closes the intervening sections that have outline level greater than *N*. The depth rises by one whatever the gap in outline levels, so headings Head A, Head C, Head C, Head B (outline levels 2, 4, 4, 3) make one section holding three subsections, with the Head Cs and the Head B as siblings at the same depth. Only a `heading` entry opens a section. 

The outline levels in the Word template are the house's choice and follow from how it marks its features (§3.2): 

- with composed title styles: `Part Title` is outline level 1 and `Chapter Title` level 2; the titles of the sections that a part or a chapter holds beside its text, its contents, notes and references, are level 3; then Head A to Head D are outline levels 4 to 7. `Box Title` is level 8, below Head D, so that a box always nests in the section it interrupts and never closes it. 
- with one `Title` for every kind of section using codes like `<part One>`: `Title` at outline level 1, then Head A to Head D at outline levels 2 to 5. 

In either case, other block heads — for figures, tables, lists, poetry, etc. — carry an outline level below Head D's, level 9 in the base, for Word's navigation pane and the lists Word builds from outline levels. They are paragraphs, not headings, so they open no section.

### 3.2 Kind

`kind` says what kind of thing the entry is, named as editors and typesetters name it, independent of the carrier format. Each carrier's style type follows from it, so a profile never names a program's style menu, and the Word marking follows from it too:

| `kind` | What it is | Word | InDesign | XHTML |
|---|---|---|---|---|
| `paragraph` | a paragraph-level run of text, or a container of one paragraph | paragraph style | paragraph style | block element and class |
| `character` | a span within a paragraph | character style | character style | inline element and class |
| `heading` | the heading of a section | paragraph style, with an outline level (§3.1) | paragraph style | `h1` to `h6` by depth, and class; no element is stated |
| `section` | a sectioning container: a part of the book with a place in its outline, which may have a heading and counts toward the depth of the headings inside it | no style of its own: its heading's style (a `heading` entry, §3.4), or a code in its own paragraph named by the entry's `name`, or a section break | its heading's style | `section`, `aside`, `nav` and class |
| `group` | a grouping container: paragraphs held together for what they are, with no place in the outline, no heading and no effect on depth | no style of its own: a code, or the run of its paragraphs' styles | none | `div`, `blockquote`, `li` and class |
| `list` | numbering or bullets shared by paragraphs | a numbering style, and a paragraph style per level (§3.5) | a named list, and the paragraph styles that refer to it by level | `ol`, `ul` and class |
| `table` | a whole table | table style | table style | `table` and class |
| `cell` | cells within a table | the conditional parts of a table style (header row, first column and so on); no style of its own | cell style, named by `style.indesign` (§3.1) | `th`, `td` and class |
| `object` | a frame, image or box as an object | no style of its own: its caption is a `paragraph` entry within it | object style, named by `style.indesign` where it has one (§3.1) | `figure`, `img` and class |

**Marking a feature in a Word manuscript.** A feature, a section, a group or an object with its members, is marked in a Word manuscript in one of two ways, and the choice is the house's:

1. **By composed style names.** The feature's members carry styles spelled with the feature first: `Box Title`, `Box Text`, `Box List`. The style name alone places a paragraph in its feature, so the feature opens with its first member's style and closes at the first paragraph not in its styles. This is the commoner way, and the base's: its containers carry a `feature` (§3.1), its titles are one style per kind (`Part Title`, `Chapter Title`, `Box Title`), and the heads section implicitly by outline level.

2. **By codes around the feature.** The members carry generic styles, `Title`, `Text`, `List`, with no feature prefix, and a code in a paragraph of its own, in the `Section` style, names the feature: `<box Objectives>` opens it and `</box>` closes it, the code being the entry's `name` and the text after it the feature's number or label. One `Title` style serves every kind of section, part, chapter and box alike, and the kind is the code's. Some houses work this way to keep the Word template small, at the cost of visible codes in the manuscript; their containers carry no `feature`, and `Text` in a box is told from `Text` outside by the open code, as the selector does by the nearest container (§3.3).

A converter should recognise both methods in any manuscript, and a third method alongside them: Word's own structure, section breaks and the outline levels of headings, which is all an untemplated manuscript has. A code takes precedence over a composed style, and a composed style over a section break. A feature that holds something in another feature's styles needs to use codes, whichever method is being used for the rest of the manuscript. For example, a box with a figure in it needs to use `<box Type>`...`</box>` around it so that the figure can be understand as occuring inside the box. The more structurally complex the content of the manuscript, the more likely the code method will need to be employed.

**Sectioning and grouping.** XHTML distinguishes between its sectioning content (`section`, `aside`, `nav`) and its grouping content (`div`, `blockquote`, `li`); the profile also keeps it as two kinds. A `section` is a part of the book: it has a place in the outline, it may open with a heading, and every heading inside it is one level deeper for it. A `group` holds paragraphs together for what they are and nothing more: the block of cataloguing data on a copyright page in a `div`, an endnote's paragraphs in an `li`, a multi-paragraph excerpt in a `blockquote`. It adds nothing to the document's section/heading hierarchy, and it never appears in the table of contents. A list's items are groups, and a list's depth is its own system (§3.5). An `object` is on the grouping side of the line too: a `figure` is grouping content in XHTML, its caption is a paragraph and not a heading, and it adds nothing to the hierarchy; it is its own kind because the carriers treat it differently (an InDesign object style, no Word style, a place in a list of figures or tables), not because it sections. The base wraps a table in a `figure` as it does an illustration, `figure.table` with its caption listed in the list of tables, so a table and a figure are two features. The element does not decide the kind: for example, the base's extract is a `blockquote` of kind `paragraph`, one styled paragraph in Word, wrapped in the element in the canonical XML; but a house's multi-paragraph excerpt might be a `blockquote` of kind `group`, opened and closed in the manuscript (either by composed style names or by codes, as explained above).

### 3.3 The XHTML form

The `xhtml` block defines what the canonical XHTML holds: the element and the attributes the element carries.

**The selector** for the entry is built from two places: the entry's `within` (§3.1), which sits beside `kind` and not in the `xhtml` block, and the block's own `element` and `class`. It is the `within` entry's selector, then `element`, then `class`: e.g., a box text entry (`within: box, xhtml: { element: p, class: text }`) would have the selector `aside.box p.text`. The container's selector applies as an ancestor, not as a parent, so the paragraph may sit in a list or a quotation inside the box. An element matches the entry with the nearest enclosing `within`; an entry with no `within` is the fallback for its element and class, so `p.text` in a chapter selects the `text` element, while `p.text` in a box selects the `box-text` element. In the Schematron the rules are ordered by that specificity, and the grammar's class lists are per element, so the two never disagree. Selectors are unique across the resolved profile (§3.8). 

A `heading` entry states no element, because its element is its depth (§3.4): its selector is its container's, then the class on any of `h1` to `h6`, so `chapter-title` has selectors `section.chapter h1.title` to `section.chapter h6.title`, and `head-a`, which has no container, has selectors `h1.head-a` to `h6.head-a` and occurs anywhere. 

The entry's `within` is not a placement constraint: where an entry may sit is stated by the container's `structure.allowed` (§3.4) or, for a container with no such list, by an assertion on the entry (§3.7).

**The attributes** are the rest of the block's keys, each spelled as it is written in the XHTML (`class`, `epub:type`, `role`, `scope`, `id`, `data-language`), and each a requirement the Schematron carries as one rule, `vocab.<entry>.attribute.<name>`, at the entry's severity (§3.6). A value is one of four forms:

| Value | Meaning | Example |
|---|---|---|
| a string | a regular expression the whole value must match, as the metadata policy's `text` is (§4); a literal matches itself | `role: doc-chapter`, `id: '[a-z][a-z0-9-]*'` |
| a list of strings | the attribute is present, and its value matches one of them | `scope: [col, row, colgroup, rowgroup]` |
| `{ set: <name> }` | the attribute is present and its value is in the named value set (§6) | `lang: { set: language }` |
| `true` | the attribute is present, with any value | `cite: true` on a quotation that must say where it is from |

A literal that contains a character the regular expression syntax reserves is escaped, so a media type is written `image/svg\+xml`; the base has few such values. Four attributes are token lists in XHTML, `class`, `epub:type`, `role` and `bps:cond`, and a requirement on one of them is read per token: a string means a token matches it, a list means at least one token matches one of them, and a set means every token is in the set.

An extension attribute other than `bps:cond` (`bps:placement` on the base's floated images) is the package's alone: the tooling writes it, a rendering removes it, and so it is no Schematron requirement. It says which entry an element is where the extension decides it: a floated image is the entry whose `bps:placement` names its side. The grammar holds the extension's values wherever it is present ([`extensions.md`](extensions.md) §6).

A value set is a named, cited vocabulary of attribute values declared once at the top level, such as the base's `language`, `epub-type` and `dpub-role` (see §6). `lang` and `xml:lang` are never `true`: a language attribute must hold a language tag, so the base writes them as `{ set: language }`.

`class` is the attribute the selector reads, and the grammar's class-choice lists follow from it. `epub:type` takes its values from the EPUB 3 Structural Semantics Vocabulary 1.1 (still part of EPUB 3.3; reading systems act on a few values, `noteref` and `footnote` for pop-up notes, `pagebreak` for page lists) and `role` from WAI-ARIA 1.2 and DPUB-ARIA 1.1 (what assistive technology reads; the W3C's authoring guide maps `epub:type` values to roles and recommends `role` for accessibility). A house that does not want `epub:type` written leaves it out; the base carries both where both exist. The base's `table` carries `role: table` and its header cell `scope` with the four values, so a layout table (`role="presentation"`) and an unscoped header are findings against those entries, with no rule outside the profile.

**`labelled`** is the one requirement that is not a single attribute: the element carries `aria-label`, or `aria-labelledby` naming an id inside it, so that assistive technology announces the section by name. Its rule is `vocab.<entry>.labelled`.

### 3.4 Structure

`structure` is what is checked of the entry's contents. All of it is optional, and every name in it is an entry name, not an element name, so a constraint survives a house renaming its classes:

| Field | Type | Meaning |
|---|---|---|
| `required` | list of entry names | entries that must each appear directly inside |
| `allowed` | list of entry names | the entries that may appear directly inside beside the `required` ones, which are admitted without being listed: the grammar gives the entry its own content model (`bps.entry.copyright`, chosen by its class), and a Schematron rule names a stray child. On any entry whose element has content: a container's children, a paragraph's or heading's inline entries, a list's items, a table's cells. Absent, the entry admits what the hand-written grammar admits for its element and kind (`base.rnc`'s inline content for a paragraph, say); given, the required entries and exactly these; `[]`, the required entries and nothing else. A required entry listed here again is an error on the profile. A `section` also takes a print page marker wherever a page begins in it, listed or not (below) |
| `heading` | `{ required: boolean, allowed: list of entry names }` \| `none` | on a `section` entry only: whether it has a heading, and the `heading` entries it may be (e.g., a chapter entry with `{ required: true, allowed: [chapter-title] }`); `required: false` admits a heading without demanding one; `heading: none`, the default, admits none. The heading comes first, with any print page marker before it passed over (below), and its element is `h1` to `h6` by depth, never stated |
| `nav` | an entry name | the `nav` entry whose list points at this entry (`loi`, `lot`, `loa`, `lov`, or a house's); the entry carries an `id` for the list to name, and the list is complete when it names every one |

A section's content model is its heading, then `required` and `allowed` together; a group's and an object's is the same two lists, an object's caption among them. There is no child a container with an `allowed` list admits that `structure` does not name, but one: the print page marker (the entry whose `epub:type` is `pagebreak`, where the profile has it on). A page marker stands at the beginning of the page it names, and where a page begins with a heading it stands before the heading, never inside it (`vocabulary-principles.md`, "A page marker stands at the beginning of the page it names"; DAISY Knowledge Base, navigation/pagebreaks). So the page markers before a section's heading are passed over when the heading is held to come first, and nothing else is; and a section admits a page marker wherever a page begins in it, as it admits its `header` and its heading, whatever its `allowed` lists, since the print page falls where print puts it. The grammar says both: `section.head` in `base.rnc` takes the profile's page marker (`bps.pagebreak`, generated into `classes.rnc`) before the heading, and every section entry's own content model takes it among its children. For text, the common case needs no list: a paragraph with no `allowed` takes the grammar's inline content, every active `character` entry and the unstyled inline elements the base grammar defines once for all text, as a house grammar defines its common inline set once; `allowed` on a paragraph or heading is for the exceptions, a chapter heading that admits only its number and its title proper, or a code listing that admits no inline entry at all. The common attributes of every element, `id`, `lang`, `dir` and the `bps:` attributes, are likewise the hand-written grammar's, stated once, and an entry's `xhtml` adds the attributes that are its own.

**Levels are position.** A heading's level is the depth of its enclosing `section` entries, and a `group` or an `object` between them adds nothing: a chapter in its own content document opens with `h1`, and the same chapter nested in a part's document with `h2`, and the base's `struct.heading.sequence` holds every heading to it. No entry states a level, and no class repeats one: the base's interior section is one entry, `section.section`, at whatever depth it sits. Which of Head A to Head D its heading carries is the editor's choice, stated by the heading entry (§3.1), not by the depth. The same holds for a list nested in a list and an index entry nested in an entry: the depth is the nesting, and the Word style follows from it (§3.5).

**A group is not a section.** An `li` that holds paragraphs, the base's `endnote`, and a `div` that holds a block of a copyright page are `group` entries (§3.2): they take `allowed` and `required` like a section, never `heading`, and a heading inside one is at the depth of the nearest enclosing section. An `li` group's nesting is its list's, so a list inside it is a level of the list (§3.5), never a section.

What is not position stays a class. The first paragraph after a heading is first by position, but the first after an extract or a list is an editorial decision, set full out when it continues the interrupted paragraph and indented when it begins a new one, so `text-first` remains an entry, and two `assertions` in the base hold `text` and `text-first` to their assigned positions. A paragraph after a space break (`text-break`) and a line of verse at its indent (`line-1` in a poem) are the editor's and the poet's, and no neighbour tells them.

### 3.5 List Levels

A `list` entry has a Word style per depth, and states them as `levels`, a map keyed by the level number as Word and InDesign count it, 1 for the outermost, each with its numbering; the depth of a list in the XHTML chooses its level:

```yaml
- name: list-number
  kind: list
  description: A numbered list.
  xhtml: { element: ol, class: list-number }
  style: { role: List Numbers }                    # the list style: Word's numbering style, InDesign's named list
  levels:
    1: { number: decimal,     text: "%1.", style: { role: List Number, modifier: '1' } }
    2: { number: lower-alpha, text: "%2.", style: { role: List Number, modifier: '2' } }
    3: { number: lower-roman, text: "%3.", style: { role: List Number, modifier: '3' } }
- name: box-list
  kind: list
  within: box
  xhtml: { element: ul, class: list }
  style: { role: Lists }                           # spelled Box Lists, from the box's feature
  levels:
    1: { text: "•", style: { role: List } }                 # Box List: no number, so no `number`
```

| Field | Type | Meaning |
|---|---|---|
| `number` | string, or absent | the numbering of the level, in CSS's `list-style-type` vocabulary (`decimal`, `lower-alpha`, `upper-alpha`, `lower-roman`, `upper-roman`, …), extended with what CSS has no keyword for as the standard meets it. Absent, or `null`, which means the same, the level is not numbered and its marker is `text` |
| `text` | string | the number text, with `%1` to `%9` standing for the number at each level, as Word writes it: `%1.` for a plain number, `%1.%2.` for legal numbering, the bullet character for a bullet. In the InDesign template it is the `^1` form, and in the stylesheet partial CSS counters |
| `style` | a style name | the paragraph style of items at this level (§3.1); its modifier is conventionally the level number, quoted so that YAML reads it as a word (`'2'`), which spells Word's own `List Number 2` |

The keys run from 1 without a gap, to 9 at most, which is as many as Word has; a patch may change a level field by field or remove the deepest with `null` (§8), and the result keeps the run. YAML reads the keys as integers; in JSON, and so in the canonical form a profile's hash is taken from, they are the strings `"1"` to `"9"`.

A list's `levels` are the numbering definition every carrier builds: in Word, one numbering instance per list style, each level with its number format, its text and a link to its paragraph style, and each paragraph style naming the list and its level, so a level is never left to inheritance (where the list style's name is one of Word's own, as `List Number` is, the template has no numbering style for it and the levels' paragraph styles carry the numbering alone: `templates/word/README.md`); in InDesign, a named list and the paragraph styles that name it by level; in the stylesheet, a partial of `list-style-type` and counters by depth that follows from `levels` (`css/README.md`), which the rest of the stylesheet imports rather than restating. Indents and spacing are the template's and the stylesheet's typography, not the profile's.

A list is grouping, not sectioning (§3.2): an item holds its paragraphs as a group does, and a list's depth is its own system, not the headings'. A list paragraph's depth in the canonical XML is the list level its paragraph style names, never an outline level, and a list's styles carry none; a run of list paragraphs is one list, a paragraph at a deeper level opens a list inside the item before it, and a heading never opens or closes a list. The outline-level rule of §3.1 nests sections and knows nothing of lists. A list item that carries attributes of its own (the index's `li`, with `epub:type: index-entry`) is its own entry, `within` the list, and takes no part in `levels`.

**A definition list** (`dl`) is a `list` entry with no `levels`: it has no numbering and no depth. Its terms and its definitions are `paragraph` entries of their own (`dt`, `dd`), each with its style, and the list states none: in a manuscript it is the run of their paragraphs, a term told from a definition by its style (`docs/conversion-spec.md` §4). The base has one, `list-definition`, with `list-definition-term` (`List Term`) and `list-definition-definition` (`List Definition`); how it is laid out, stacked or in two columns, is a house's design and not an entry. A list with no levels that does state a style has that one paragraph style in the templates, shared by its terms and its definitions, which a converter can tell apart only by taking them in turn; the base has no such list.

### 3.6 Severity

`severity` is the one vocabulary every finding uses:

| Severity | Effect |
|---|---|
| `notice` | informational; never affects the determination |
| `warning` | must be reviewed where the house says so; makes a title `conditional` |
| `failure` | blocking; makes a title `failed` |

An entry's `severity` is the severity of the findings of the rules that follow from its `xhtml` and `structure` (§3.7), and `failure` when it sets none; each of its assertions states its own. A check in the audit section (§9) carries its own.

### 3.7 Assertions

Everything the grammar cannot state directly is stated as Schematron assertions, and the profile is where these assertions are written. An assertion is one rule: an XPath 3.1 `test` that must hold, the `message` a reader sees when it does not, a `severity`, a `citation` and a stable `id` to identify the test. On an entry, the context is the entry's selector (§3.3) and is not written; at the profile level (§2, `assertions`), the assertion carries its own `context`.

```yaml
- name: footnote
  kind: paragraph
  xhtml: { element: aside, class: footnote, epub:type: footnote, role: doc-footnote }
  assertions:
    - id: note.backlink
      test: "(.//a)[1][contains-token(@role, 'doc-backlink')]"
      message: A note's first link is a backlink to its reference.
      severity: failure
      citation: DPUB-ARIA 1.1 doc-backlink; DAISY Knowledge Base html/notes
```

```yaml
assertions:
  - id: struct.lang.document
    context: "/h:html"
    test: "exists(@lang) and @lang = @xml:lang"
    message: The document declares its language in lang and xml:lang, equal.
    severity: failure
    citation: EPUB 3.3 Content Documents §2.4.3; WCAG 2.2 3.1.1
```

A constraint an entry can state for itself is stated on the entry, so the constraint is written, cited and patchable by id. For example, where a chapter's endnotes may sit, when the chapter container has no `allowed` list; in the following test, a chapter's endnotes sit directly inside the chapter: `exists(parent::h:section[contains-token(@class, 'chapter')])`.

Profile-level assertions are for what crosses entries: the document's language, heading sequence, the uniqueness of labels.

The Schematron carries one rule per assertion, per attribute of `xhtml` and per `structure` field, with the id, severity and citation carried as rule properties, so that a finding from any validator names the rule the way every other finding does and the audit section (§9) can list it as must-review. The base's own constraints are written this way, in `base.yaml`, each with its check-catalogue id and public citation; a house adds its own with a citation to its style guide. Ids are unique across the resolved profile, a profile-level assertion must have a context and an entry's must not, and a test that does not parse is an error in the profile. A child overrides a base assertion by restating its id and disables one with `disabled: true`, as with entries.

**Parameters.** What a house may tune in an assertion is a parameter beside its test, never a constant inside it. `parameters` maps a variable name to a string, a number, a boolean, a list of them (an XPath sequence) or a map of them by string key (an XPath map, whose values may be lists); the test reads each as `$name`, and each is written as a Schematron `<let>` in the assertion's rule, so a house's Schematron carries the house's values. A house that tunes a base assertion restates it whole under its id, with its own parameters.

```yaml
assertions:
  - id: struct.heading.as-paragraph
    context: "h:p"
    parameters: { classes: [title, head-a, head-b, head-c, head-d] }
    test: "empty(tokenize(@class)[. = $classes]) or (@role = 'heading' and exists(@aria-level))"
    message: A paragraph does not carry a heading's class unless it stands as a heading deeper than six (role heading, aria-level).
    severity: failure
    citation: WCAG 2.2 1.3.1; DAISY Knowledge Base html/headings
```

**Variables of the test's own.** Independently of parameters, a test may bind names for itself with XPath's `let … return`, to say a thing once and use it twice. These are the assertion's, not the house's: nothing outside the test sets them, and a house that wants a different value changes the test. The two are different things with one word between them, the Schematron `<let>` that `parameters` becomes and the XPath `let` the author writes, and neither needs the other.

```yaml
assertions:
  - id: struct.aside.label-unique
    context: "h:aside[@aria-label]"
    test: "let $l := @aria-label return count(//h:aside[@aria-label = $l]) = 1"
    message: Boxed-matter labels are unique within the document.
    severity: warning
    citation: WCAG 2.2 2.4.6; DAISY Knowledge Base html/asides
```

An assertion may use both. The skip-link rule takes the link's class and text from the house and binds the block the link must precede for itself:

```yaml
assertions:
  - id: table.skip-link
    context: "h:table"
    parameters: { class: table-skip, text: Skip the table }
    test: >-
      @role = ('presentation', 'none') or empty(.//h:th) or
      (let $b := (ancestor::h:figure[1], parent::h:div, .)[1],
           $a := $b/preceding-sibling::*[1][self::h:p][contains-token(@class, $class)]
                   /h:a[normalize-space(.) = $text][starts-with(@href, '#')]
       return exists($a) and exists($b/following-sibling::*[1][@id = substring($a[1]/@href, 2)]))
    message: A skip link with the profile's text comes just before a data table and targets the element just after it.
    severity: warning
    citation: DAISY Knowledge Base html/tables (skip links); WCAG 2.2 2.4.1 (bypass blocks)
```

**The rules beside the assertions.** The Schematron also carries one rule for each attribute of `xhtml` and each `structure` field of each active entry, with the id `vocab.<entry>.<aspect>`, the entry's severity (failure when it sets none), a citation, and the catalogue check it belongs to as a property: `attribute.<name>` (`struct.semantics.required`), `labelled` (`struct.section.labelled`), `allowed` and `required` (`struct.grammar`), `heading` (`struct.heading.sequence`: the heading is present where required, is one of the heading entries admitted, and comes first, the print page markers before it passed over, §3.4) and `nav` (`nav.loi-lot.required`: a member carries an id for the list to point at, and the check reads from the profile which entries each list names). A finding from one of these rules names the entry, so `vocab.chapter.attribute.role` says which entry's role is missing.

**Namespaces.** Schematron has no default namespace, so XPath in an assertion names elements by prefix, and the prefixes it may use are those the resolved profile binds in `namespaces` (§5): the base's six, `h` for XHTML (`h:section`, `.//h:a`), `epub` (`@epub:type`), `bps` for the standard's extensions, `math` for MathML, and `xs` and `xml`, and any the house adds. The Schematron declares each as an `<ns>`, and a test that uses a prefix the profile does not bind is an error in the profile. 

What the profile does not allow, deliberately: a Schematron rule that is not in the profile. A house may write its Schematron file by hand or have it written, but every rule in it is one of the profile's, an assertion or a rule that follows from an entry, with its id, severity and citation, so that the rules stay in the profile with the rest of the house's knowledge and the audit can explain every finding by rule id.

### 3.8 What is enforced on a profile

The vocabulary has principles a profile must keep ([`vocabulary-principles.md`] (`vocabulary-principles.md` in the standard) §1). Those that are properties of the profile are checked every time a profile is validated and resolved, and every problem is reported, one per line; those that are properties of a document are assertions in the base (§3.7) and run on every document.

| Rule | Why |
|---|---|
| Entry names are unique | a name is a key and a section code |
| Selectors (the `within` entry, `element`, `class`) are unique among active entries | an element is one entry |
| A `heading` entry states no element, and no other entry's element is `h1` to `h6` | a heading's element is its depth |
| A `section` entry's element is sectioning content: `section`, `aside`, `nav`; a `group` entry's is grouping content: `div`, `blockquote`, `li` | the kind is stated, and XHTML's own distinction holds the element to it |
| `heading` is on a `section` entry and names `heading` entries; `outline_level` is on a `heading` or `paragraph` entry's style, required on a heading's and absent from a list's levels; `levels` is on a `list` entry, keyed 1 to 9 without a gap, each level with a `text` and a `style`, and `number` a `list-style-type` keyword when given | they are facts about sections, headings and lists, and Word has nine list levels |
| `within` names a `section`, `group` or `object` entry | containment is a reference to an entry, so it survives a house renaming its classes |
| A `section` or `group` entry's `style` holds `feature` alone; an `object` entry's holds `feature`, and `indesign` where it has an object style; a `cell` entry's holds `indesign` alone; any other entry's holds no `feature`; a container some entry is `within` has one | the feature is the container's, stated once; a container is otherwise structure, and its heading or caption carries the style; a cell and an object have a style in InDesign alone, which has no parts to compose it from |
| `nav` names a `nav` entry; names in `structure` are entries; what an entry that is on names in `structure` (`required`, `allowed`, `heading`, `nav`) is on too | constraints survive a house renaming its classes, and a house that switches an entry off mends the entries that name it |
| A `paragraph`, `character`, `heading` or `list` entry's class is its style's class (role and modifier, hyphenated) | one spelling, composed from the parts |
| No two active entries `within` one container (or none) spell the same style name in a carrier, Word's and InDesign's counted separately with their overrides applied, or share a class, within one kind of style; a list's level styles count; and no two name one InDesign cell style, or one object style | a style name and a class each map to one entry given the container, which the open code or composed style tells in a manuscript, as the nearest container tells the selector in the XML; a house that composes its names has no two alike anywhere |
| An attribute value is a non-empty string that compiles as a regular expression, a non-empty list of them, a `set` the resolved profile declares (or `conditions`), or `true`; `class` is a literal string; `lang` and `xml:lang` are never `true` | the Schematron carries a rule for each, and a language attribute must be a language tag |
| A value set has a citation and exactly one of `values` (non-empty) or `pattern`; set names are unique | a set is a cited vocabulary, closed or open |
| Every prefix used in an `element`, an attribute key or an assertion test is bound in `namespaces`; the base's six prefixes are bound to their URIs and to no other; the house grammar's declarations agree with the profile's | one binding per prefix, stated once, shared by the grammar, the vocabulary and the Schematron |
| A styled `character` entry requires no styled `character` child | spans do not nest; the spans written around a number's ordinal have no style and may group |
| Base style names are unique, compared without regard to case; a base style's `based_on`, `templates.default_base_style` and a style's `based_on` each name a base style; no base style is based on itself, at any remove; `based_on` is on a `paragraph` or `heading` entry's style, a `list` entry's that has no levels, or a list level's, and not on a style that is itself a base style | every paragraph style of a template has one base, which the profile states or the rule finds (§5.1) |

A disabled entry is kept but takes no part in the one-to-one rules, so a house that disables an entry may reuse its style name. An entry that is on may not require or allow one that is off, nor name one as its heading or its list: the house that switches an entry off patches each entry that names it (`structure: { allowed: [...] }`, `structure: { nav: null }`), and a profile that does not is refused when it resolves, with the entry and the name. An entry inside a container that is off is off with it.

## 4. The metadata policy

```yaml
metadata_policy:
  required:
    - id: language                      # required: stable key; what a child overrides by
      element: dc:language              # required: the element, with prefix
      attributes: { }                   # attributes the element must carry; each value a regex matched in full
      text: null                        # a regular expression the text must match in full
      citation: EPUB 3.3 §3.4.3         # required: the public specification or guidance cited
      tool_conditions: [ ]              # tool versions the rule is conditional on, such as "epubcheck >=5.0"
      severity: null                    # of the finding when the rule is not met: failure when not set; a specification's SHOULD is a warning
      reason: null                      # why the rule exists, in a sentence (every prohibition has one)
      disabled: false                   # set `true` to remove a base rule from the house policy (§8)
  prohibited: [ ]                       # the same rule shape: entries that must be absent
  guidance:                             # the public guidance the policy follows
    - { source: EPUB Accessibility 1.1, version: null, date: "2026-11-01", url: https://www.w3.org/TR/epub-a11y-11/ }
```

### 4.1 A rule

A rule matches a package-document element by name, by its attributes and optionally by its text. Every value in a rule is a regular expression matched in full, attribute values and text alike; a literal with no metacharacters is its own regex, so `property: schema:accessMode` means exactly that and `refines: "#.*"` is a pattern. `required` rules must match at least one element; `prohibited` rules must match none. Every rule carries a public citation; a rule without one is rejected at load. A finding is a failure unless the rule sets `severity`: the base follows its sources, so a specification's MUST is a failure and its SHOULD a warning (EPUB Accessibility 1.1 §2.2 makes `accessMode`, `accessibilityFeature` and `accessibilityHazard` a MUST and the summary and `accessModeSufficient` a SHOULD). `since` records the guidance version the rule was taken from and `reason` why it exists; a prohibition always says why. `tool_conditions` lets a rule apply only under given tool versions (`epubcheck >=5.1` holds when the run names EPUBCheck 5.1 or later; a rule whose tool is not named is not applied), so a policy can follow EPUBCheck across releases without forking. A value that is not a valid regular expression is a finding against the profile (`profile.metadata.pattern`), and that rule is not applied.

The same policy governs the package document of a built EPUB and the control file of a package (`docs/package.md`), whose metadata has the same shape, so a metadata finding is the same before and after the build. An evaluation of the policy against either document is given the name and version of each tool that ran, for the tool conditions.

### 4.2 Guidance

`guidance` records which public documents the policy follows, with the date each was read, so a policy can be re-verified against current guidance and the date of every threshold is known.

### 4.3 A certifier's rules

A house that follows a certifier beyond the public specifications does not write the certifier's rules into its own policy. It includes a **layer** (§8): a dated profile fragment, maintained once in the standard repository under `certifiers/`, that carries the certifier's metadata rules, assertions and guidance. Dropping the certifier is removing one line from `layers`; a change in the certifier's requirements is a new dated layer file, and every house that pins the old one by hash is unaffected until it moves.

## 5. The house grammar, stylesheets and templates

```yaml
grammar:
  house: { path: profiles/a-house/grammar/house.rnc, sha256: … }   # sha256 recorded beside the path
stylesheets:
  house:  { path: css/base.css, sha256: …, version: "bps-base.css 0.2.0 2026-11-02" }   # sha256 and version written when it is built
  fonts:  { path: css/fonts.css }   # the @font-face declarations, separate so a house may drop them
  vendor: null                 # one additional vendor stylesheet the house allows
templates:
  base_styles:                        # §5.1: the styles a template's paragraph styles are based on
    - { name: Text }
    - { name: Copyright Text, based_on: Text }
    - { name: Title }
    - { name: Head A }                # stated so that it is based on the root, and not on the default
  default_base_style: Text            # §5.1: the base of a style that states none and whose role has no base style
  word:
    path: templates/word/base.dotx
    sha256: null                      # written at release
    extra_styles: [ ]                 # style names the template defines beyond the vocabulary's
    shortcuts:                        # keyboard shortcuts for styles; Windows and Mac differ
      - { style: Text First, windows: Ctrl+Shift+1, mac: Cmd+Shift+1 }
    macros:                           # macros the template carries (a .dotm), each named and described
      - { name: InsertSectionCode, description: Inserts a section code paragraph., windows: Alt+C, mac: Ctrl+Opt+C }
  indesign: { path: templates/indesign/base.indt }
```

**The house grammar.** The base grammar (`grammar/base.rnc`) includes `house.rnc`, the include point where a house adds the XHTML elements its vocabulary names that the base grammar lacks: `bps.house.flow` for block elements and `bps.house.inline` for inline ones, each `notAllowed` in the base. A house that adds such elements writes its own `house.rnc` by hand, under `profiles/<house>/grammar/`, defining them with their class patterns from the house's `classes.rnc` (a house of technical books might add `pre`, `code` and `dfn`), and names it in `grammar.house`. A house that adds no element, as Book Production Press does not, names none, and a validation under it uses the base's empty include point. It adds XHTML elements there and `bps:` tokens in its vocabulary, never `bps:` elements (`docs/extensions.md` §10). The house's `classes.rnc` and `schematron/house.sch` follow from the resolved profile beside it, the base's entries and rules included, and a validation under the house composes the base's `base.rnc`, `bps.rnc` and `package.rnc` with the house's `classes.rnc` and `house.rnc` and runs the house's Schematron in place of the base's. Like a stylesheet, the file is named by path and identified by its SHA-256, which is recorded beside the path in development and pinned at release; a released profile names it by hash. Under `extends`, `grammar.house` is the child's when set, else the parent's, and a layer may not carry it. The base names none.

**Namespaces.** Every prefix the grammar, the vocabulary and the assertions use is bound once, at the top level, in `namespaces`, prefix to URI. The base binds its six explicitly, and no profile may rebind them:

```yaml
namespaces:
  h: http://www.w3.org/1999/xhtml
  epub: http://www.idpf.org/2007/ops
  bps: https://bookproductionschema.org/ns
  math: http://www.w3.org/1998/Math/MathML
  xs: http://www.w3.org/2001/XMLSchema
  xml: http://www.w3.org/XML/1998/namespace
```

A house adds its own (`kp: https://koganpage.com/ns`), merged by prefix under `extends`, and may then use it in all three places: an entry's `element` or an attribute key (`kp:note`, `kp:source`), the house grammar, which declares the same prefix with the same URI and defines the elements and attributes, and an assertion's test. A house may add namespaced elements as well as attributes; the rule in `extensions.md` §9 that keeps new elements out of a house's hands applies to the standard's own `bps:` namespace, which is not a house's to extend, and not to a namespace the house owns. The grammar requires a document to declare every house namespace it uses on its root, as it does `epub` and `bps`; the Schematron declares an `<ns>` for every bound prefix; and the canonical JSON a profile's hash is taken from carries the bindings, so a house that adds one changes its hash as any other change does. A prefix used anywhere in the resolved profile and not bound, a base prefix bound to another URI, and a house grammar whose declaration disagrees with the profile's are each an error in the profile (§3.8). The control file's namespaces are the package grammar's and are not extended this way.

**The profile bundle.** A tool that checks a book may have no copy of the standard's repository, so the files a profile names by hash travel with it: the profile bundle is one zip of `profile.json`, the resolved profile, and `files/<sha256>` for every file the profile names with a hash (the house grammar, and the house, fonts and vendor stylesheets). A reader of a bundle refuses a file whose bytes do not hash to its name, and a bundle that lacks a file the profile names.

A Word template may carry **keyboard shortcuts** and **macros**. Shortcuts are stated per style in the profile; because Windows and Mac keys differ, a house that uses them has two templates, one per platform, from the one manifest. The base states five, which every house inherits, each taking over the keys Word itself gives the formatting: `Ctrl+B` and `Ctrl+I` (`Cmd+B` and `Cmd+I` on a Mac) for the `Strong` and `Emphasis` character styles, `Ctrl+Shift+K` (`Cmd+Shift+K`) for `Small Caps`, `Ctrl+Shift+=` (`Cmd+Shift+=`) for `Superscript` and `Ctrl+=` (`Cmd+=`) for `Subscript`, so that the keys every writer presses for bold, italic, small capitals, superscript and subscript apply a style the conversion keeps rather than direct formatting it must guess at. A shortcut names a paragraph or character style of the manifest by its composed name, and its keys as modifiers then one key joined by `+`: `Ctrl`, `Alt` and `Shift` on either platform, `Opt` (or `Option`) and `Cmd` (or `Command`) on a Mac, and a letter, a digit, `=` or `F1` to `F24`; it needs `Ctrl`, `Alt` or `Cmd`, so that it never replaces typing, and no two shortcuts on a platform share their keys or their style. The manifest lists them, and the platform templates carry them as Word's key map customisations (the part `word/customizations.xml`, as Microsoft's MS-OI29500 and MS-OE376 specify it): `<house>-windows.dotx` and `<house>-mac.dotx`, beside the platform-neutral template `templates.word` names, which carries none. A check of a platform template against the profile reports a shortcut the template lacks (`word.shortcut.missing`) or binds to other keys (`word.shortcut.different`). Macros are listed by name and purpose so the editorial guide can teach them; the VBA itself lives in the macro-enabled template (`.dotm`), maintained by hand, and a check of the template against the profile reports a listed macro the template lacks. The base carries none until a working editor asks for one.

A stylesheet is identified by its SHA-256 and the version comment inside the file; the audit's stylesheet check compares the hash in the profile with the file in the package. **No one types a hash.** A profile in development references everything by path: the parent, the layers, the stylesheets, the templates. At release, the hashes are computed and written (each stylesheet's, template's and house grammar's SHA-256, and `extends` and `layers` pinned by the content address of what the path resolved to), and the released profile is what the archive stores and the audit reads. A house editor edits paths; the hashes are the tool's record of what those paths meant on the day. A title may carry a stylesheet of its own that overrides the house's; that needs no permission in the profile, and the audit reports it and checks its selectors against the vocabulary like any other. The base and house stylesheets are authored in SCSS and compiled to plain CSS by a Sass compiler (`css/README.md`); the hash is taken over the compiled file, which is what the package carries. A vendor stylesheet and a per-title stylesheet are plain CSS. A template manifest names the file, its hash when pinned, and any style names the template must define beyond those the vocabulary implies (`extra_styles`). The Word styles a profile implies follow from the vocabulary's style names, so the template is checked against the profile rather than maintained beside it.

**The InDesign template** is made by hand in InDesign, since its file cannot be written as data and its design is a designer's. What it must hold follows from the profile, as the Word template's styles do: a paragraph style for every `paragraph` and `heading` entry and for every level of a `list`, with the base styles they stand on (§5.1); a character style for every styled `character` entry; a table style for a `table`, a cell style for a `cell` and an object style for an `object` that names one (§3.1); a named list for each `list` a level of which is numbered, which those levels' paragraph styles refer to; and the three paragraph styles of a forced break, `ForceNextPage`, `ForceOddPage` and `ForceEvenPage`, since a forced break (`docs/extensions.md` §6) is exported as an empty paragraph in one of them, whose start setting makes the break. The **style manifest** lists them by kind, each with the style it is based on, and is generated from the profile beside where the template lives: `templates/indesign/manifest.yaml` for the base and `profiles/<house>/templates/indesign/manifest.yaml` for a house, with the same list for whoever builds the template in `styles.md`. A template conforms when it has every style of the manifest, by name and kind, at the root of its kind: an exported document names every style at the root, so a style kept in a style group is not found. A check of a template against the profile reads the template's copy saved as IDML, and reports three things: a style the template lacks, which fails it; a style based on something other than the manifest says, which is reported and does not fail it; and a style of the template that no entry uses, which is listed and does not fail it, since a template has styles of its own (a running head, a folio). `templates.indesign` names the template's file once there is one.

### 5.1 The base styles of the templates

A style of a template takes everything from the style it is based on and adds only what is set on it. A house has well over a hundred paragraph styles, and a template in which each is designed by itself is over a hundred jobs. So the paragraph styles stand in a hierarchy, and a template is designed from the top of it down, each thing once, on the highest style that it is true of: set the type of `Title` and the title of every section of the book follows, in Word and in InDesign alike.

**The hierarchy is about appearance.** A style sits under the style it most looks like, which is often not the style it is most like in meaning, so that a change to a template's design touches as few styles as it can. A figure's alternative text follows the figure's caption and the letters of an index follow its entries, because that is how each is set. `docs/word-style-hierarchy.md` gives the base's whole hierarchy as a tree, with its rules and the reasons for them; `templates/word/styles.md`, generated from the profile, is the same tree as the templates have it.

**The base styles** are the styles that others are based on, and the styles that stand alone on the root. The profile states them once, in `templates.base_styles`, each with the base style it is itself based on:

```yaml
templates:
  base_styles:
    - { name: Text }
    - { name: Copyright Text, based_on: Text }
    - { name: Title }
    - { name: Section Title }
    - { name: Figure Caption }
    - { name: Figure Alt, based_on: Figure Caption }
    - { name: Source }
    - { name: List 1 }
    - { name: List 2, based_on: List 1 }
    - { name: Head A }
    - { name: Authors }
  default_base_style: Text
```

A base style's `name` is a style's whole name, as a template spells it. Most are styles of the vocabulary, each the first style of its group, which the rest of the group follows: `Copyright Text` for the copyright page, `Figure Caption` for figures, tables, audio and video, `Source` for credit lines, `Footnote Text` for notes. A few are no entry's style and are named for a role alone: `Title`, `Section Title` and `Number` in the base. A base style with no `based_on` is based on the carrier's own root style: `Normal` in Word, `[No Paragraph Style]` in InDesign. The root is the base of most styles, and a style that stands alone on it, with nothing based on it, is stated among the base styles too, so that it does not fall to the default: `Head A` to `Head D`, `Subtitle`, `Authors`, `List Head` and five more in the base.

**The based-on rule.** What a paragraph style is based on is found in this order, and nobody sets it by hand in a template:

1. A style that is itself a base style is based on what `base_styles` states for it: `Copyright Text` on `Text`, `Figure Alt` on `Figure Caption`, `Text` and `Figure Caption` on the root.
2. A style that states `based_on` (§3.1) is based on the base style it names: `Copyright Notice` on `Copyright Text`, `Figure Credits` on `Source`, `Box Title` on `Section Title`, `List Number 1` on `List 1`.
3. Otherwise it is based on the base style named by its role and modifier, where there is one. The base has none such; a house that states a base style `Text First` has its own `Sidebar Text First` follow it.
4. Otherwise on the base style named by its role: `Chapter Title` on `Title`, `Box Text` and `Text First` on `Text`, `Chapter Number` on `Number`.
5. Otherwise on `default_base_style`, which is `Text`, the running text's style, in the base. A profile that states no default bases such a style on the carrier's root.

So in the base a style states its base where it follows the first style of its group; the role alone finds the base of the title of a section of the book, of a style named for a kind of text and of a number; and a style that stands on the root is a base style that says so. No style of the base falls to the default. A style a house adds may: it is based on the base style its role names (a house's `Sidebar Text` on `Text`, its `Sidebar Title` on `Title`), else on `Text`, and the house states `based_on` where another is meant (`Section Title`, for the title of something inside a section) or states the style as a base style to stand it on the root. `Endorsements Text` and `Dedication Text` are among the base styles for the same reason as the rest that stand alone, and for one more: their role would put them on `Text`.

The rule reads the style's name in the carrier and its parts, so a style renamed in one carrier (`word`, `indesign`) is still built on its role's base style, and the Word template and the InDesign template have the same hierarchy. Character and table styles have no base style: each is based on its carrier's default (`Default Paragraph Font` and `Normal Table` in Word, `[None]` and `[No Table Style]` in InDesign), as an InDesign cell style and object style are on `[None]`.

**A base style is an entry's style, or it is for design only.** Where a base style's name is the style of an active entry (`Text`, `Copyright Text`, `Figure Caption`, `Source`, `List 1`), it is that entry's style and a writer uses it. Where it is no active entry's, it exists so that the styles built on it can be designed in one place: a template hides it from a writer's list of styles, and a paragraph left in one in a manuscript is reported as a style the profile does not name (`ingest.style.unmapped`), never read as one of the styles built on it. Three in the base are for design only: `Title`, the base of the title of a section of the book, where a page break before the title belongs; `Section Title`, the base of a title inside a section, where it does not; and `Number`. A template holds a design-only base style only while a style stands on it, so a house that switches off every entry built on one has a template without it.

**A base style whose entry a house switches off** is kept for design in the same way. A group's base is one of the group's own styles, and a house may switch off that entry and keep a style built on it: a house with no source lines still credits its figures. Its templates then hold `Source` for design only, hidden from a writer's styles and formatted as the design has it, with `Figure Credits` based on it, so that the credit line looks as it was designed and nothing is written onto it to stand in for what it takes from its base. A paragraph left in `Source` in that house's manuscript is reported as one left in any design-only style is. The base style leaves the house's templates when the house switches off the last style built on it. A list's level that is kept this way is no level of any list in that house's templates, and each level built on it names its own list.

**List levels.** A list whose levels have a marker (a number, or a marker's text) is a list in Word: its level takes its marker and its indent from the list (§3.5), and each level's style names it. A list whose levels have none is not: a contents line, an index entry, an entry of a list of figures or of tables, and an item of the base's plain list are plain paragraphs, their styles name no list, a template holds no list definition for them, and each stands where its own style puts it. Generating a template takes the list off such a style, whatever the design has on it, keeps an indent the style states, and gives a level below the first that states none a quarter of an inch for each level above it; a first level that states none is at the margin. A level based on another such level at its own depth has that level's indent with the rest of its paragraph format and is given none of its own. That is how a house has an ordered list whose numbers are not shown: the base has none (it had `list-unnumbered` until 3 December 2026, and the plain list, `list`, is its one list with no marker), and a house that needs one states the entry in its own vocabulary, an `ol` with a class of its own, no marker at any level, and each level's style based on the plain list's level at its depth (`List 1`, `List 2`, `List 3`); with its rule in the house's stylesheet (`list-style-type: none`) and its class in the house's grammar. Its items are then plain paragraphs in Word, told from the plain list's by their styles alone. One case keeps a list with no marker a list in Word: where its level's style is based on a level that has a marker. It then names a list of its own with no marker, which is what keeps the other's marker off, and nothing follows its empty marker. No list of the base is so; a house's may be, where it gives its plain list a marker and has a list with none on its levels. In Word a style based on a level's style takes that level's place in the list with the rest. So a style that is no list's level may be based on a level that has a marker only with its numbering cut: the template writes on such a style that it is in no list, and it has the level's look, with neither the level's marker nor the list's indent. Generating a template writes the cut and refuses nothing for it, whatever marker the level has, and a check of a template reports a style that lacks it. No style of the base is so: `TOC Front`, `TOC Part` and `TOC Back` follow `TOC Level 1`, and `Index Letter` follows `Index Entry 1` (in Word, `TOC 1`, and `Index Heading` on `Index 1`), which name no list, so nothing is cut from them; a house's style under a level with a marker is. The head over a list and a definition list's term and definition, which look like no level, are on the root. An InDesign template is made by hand, and there such a style is given no list in its own bullets and numbering. The levels of every list are based, level for level, on `List 1`, `List 2` and `List 3`, the plain list's levels, of which the second and the third are based on the first; each level with a marker names its own list, so it takes none from the level it follows. A level may itself be based on a style that is no level, as the levels of the two lists of endnotes are on `Footnote Text`. A paragraph style that is no level and is based on none names no list in a template.

**Names a carrier already has.** A base style whose name is one of Word's own styles (`Title`, `Footnote Text`) is Word's style in the template, as any profile style of such a name is (`templates/word/README.md`). A base style has one name here for both carriers, the name the profile composes for the style it is. Where that style states another name for Word (§3.1: `TOC Level 1`, whose style states `word: TOC 1`), the base style is that style, and has that name in a Word template: a style that states `based_on: TOC Level 1` is based on `TOC 1` in Word and on `TOC Level 1` in InDesign. So `based_on` and this list always name a base style as the profile composes it, whatever a carrier calls it. Word has one style of a name whatever its type, so a design-only base style may not share its name with a character or table style of the profile: a house whose character style is `Number` states `based_on` on the styles the base builds on the base style `Number`, and its templates then need no paragraph style of that name. Generating a template refuses a profile that leaves such a clash.

Under `extends` (§8) the base styles merge by name: a child's base style replaces the parent's of that name, whole, a new name is added after the parent's, and `default_base_style` is the child's when it states one. A child changes one style's base with a patch (`vocabulary_patches: [{ name: figure-credits, style: { based_on: Text } }]`), and `based_on: null` there removes what the parent's style states, so that the rule finds the style's base again.

The base's own base styles are `Text`, with `Copyright Text`, `Epigraph Text`, `Quote Text`, `Box Text` and `Footnote Text` based on it; `Title`, `Section Title` and `Number`, which are for design only; `TOC Level 1`; `Poetry Line 1`, with `Poetry Line 2` based on it; `Dialogue Speech 1`; `List 1`, with `List 2` and `List 3` based on it; `List Term` and `List Definition`; `Table Text`, with `Table Head` based on it; `Figure Caption`, with `Figure Alt` based on it; `Source`; `Bibliography Entry`; and `Index Entry 1`: twenty-five that others follow. Thirteen more stand alone on the root: `Subtitle`, `Head A` to `Head D`, `Authors`, `Title Page Edition`, `Title Page Publisher`, `Endorsements Text`, `Dedication Text`, `Signature`, `List Head` and `Table of Figures`. In Word `TOC Level 1` is `TOC 1` and `Index Entry 1` is `Index 1`. No style is more than three steps below the root.

## 6. Targets, conditions and value sets

```yaml
targets:
  - { name: kindle, path: targets/kindle.yaml, version: null }
conditions:
  - { name: print,   kind: medium, description: Content that appears only in print. }
  - { name: digital, kind: medium, description: Content that appears only in digital renderings. }
value_sets:
  language:
    citation: BCP 47 (RFC 5646), the well-formedness of a language tag
    pattern: '[A-Za-z]{2,3}(-[A-Za-z0-9]{1,8})*'
  epub-type:
    citation: EPUB 3 Structural Semantics Vocabulary 1.1
    values: [abstract, acknowledgments, afterword, answer, answers, appendix, …]
  dpub-role:
    citation: DPUB-ARIA 1.1
    values: [doc-abstract, doc-acknowledgments, doc-afterword, …]
```

A target is a vendor rendering target the house produces, pointing at the target's rule file in the standard repository. A condition is one token in the conditions vocabulary ([`extensions.md`](extensions.md) §3.1), matched whole and never as a substring; `kind` is `medium` (print against digital and the like), `edition` (an edition or translation) or `target` (a vendor rendering target). Both lists merge by name under `extends`.

**Value sets.** A value set is a vocabulary of attribute values kept somewhere else, a language code, a structural semantic, an ARIA role, declared once by name so that an entry constrains an attribute to it (`lang: { set: language }`, §3.3) rather than copying the list. Each set carries the citation of the vocabulary it comes from and either its `values`, when the vocabulary is closed, or a `pattern`, a regular expression the whole value must match, when it is open and only its form can be checked. The base declares `language`, `epub-type` and `dpub-role`. `lang` is the reason for the form: a language attribute with a value that is not a language tag is wrong, and the set catches it with the same test the metadata policy applies to `dc:language` (§4). A profile's `conditions` are a value set under that name without being declared twice, so `bps:cond: { set: conditions }` holds every token to the conditions the profile defines. A set's name is unique in the resolved profile; a house adds a set or replaces one whole (§8); and an entry that names a set the resolved profile lacks is an error.

### 6.1 Generated matter

Some of what a book carries is never typed: the contents, an index, the link back from a note, the link that skips a table, the summary of a long description. What it lists comes from the book, and how it reads is the house's, stated here so that no tool supplies it:

```yaml
generated:
  words:                        # the words of generated labels beside the entries' own names
    back_to_note: Back to note  # before a note's number, naming the link back to its call
    back: "\u21A9"              # the link back from a note: ↩
    skip_the: Skip the          # before what a skip link skips: "Skip the table"
    description_of: Description of   # before what a long description describes
  contents:
    depth: 1                    # 1: the top-level sections; 2: each one's own sections too
    body: [part, chapter]       # the epub:types the body is made of
    closing: [conclusion, epilogue, afterword]   # types that close the body straight after it
  index:
    sort: letter-by-letter      # or word-by-word
    run_in: false               # sub-entries in a list within the entry, or run in after it
    letter_heads: true          # a head before each letter's entries
    ignored: [a, an, the, of, …]   # the words a sub-entry sorts without when it begins with them
```

**Words** are the house's language for what a generated label says beside the profile's names: a label made from an entry (`Figure 1.1`) takes the entry's name, and these take the rest.

**The contents** lists the top-level sections that follow it, and a part's chapters under the part whatever the depth. At a `depth` of 2 each section's own sections are listed under it, and so on down. A section before the first of a `body` type is front matter, and one after the last, past any of a `closing` type straight after it, is back matter; each kind is listed with its own item entry where the profile has one (`toc-front`, `toc-back`, `toc-part`). These rules are the house's whole say in what its contents lists: a contents typed in a manuscript is never the book's, and where a typed one differs from the one these rules make, a conversion says so in notices (`ingest.contents.differs`; `docs/conversion-spec.md` §8). The differences are the rules a house's editors apply, and this is where a house states the ones it means to keep.

**The index** is sorted letter by letter (spaces and punctuation ignored) or word by word (spaces kept), on the sort key an entry gives where it gives one; a sub-entry sorts without the `ignored` words it begins with. Run in, the sub-entries follow the main entry after a colon, parted by semicolons; otherwise they are a list within it.

Each field merges on its own under `extends` (§8): a house that states `index.sort` keeps the rest of its parent's section. The base states every field.

### 6.2 The specimen

A profile's specimen is the book made from it to show it: a package that uses every active entry of the resolved profile at least once, the EPUB packed from it and its Word manuscript in the profile's template (`exemplar/README.md`). It is what a vendor is handed as "produce this", and what a house shows as its own. The profile states which of two forms it takes:

```yaml
specimen:
  form: plain                   # full (the default) | plain
```

| `form` | What the specimen is |
|---|---|
| `full` | Every entry in every arrangement a manuscript may hold it in: parts; text that returns to a section after a subsection; a box with a title and one without; a section in a document of its own; conditional paragraphs; and a run-in label naming each style the first time it is used (`Text First.`). Its manuscript has a section code (§3.2) wherever a style alone cannot say where a feature begins and ends, the cover's among them. No more than five paragraphs of running text stand in a row in it, since it is there to show every style and a longer run of one shows nothing more. It is the specimen a converter is proved on, and the base's. |
| `plain` | A book as an author of the house writes one, for a house whose manuscripts take no section codes. Every active entry is used, arranged so that none needs a code: a chapter's own text stands before its first head, and once a head has opened a section every paragraph after it is in a section, so no text returns to a level it has left; a feature with no heading is followed by something else, never by another of its kind; a box has its title and holds only its own styles; a section with no heading is not written; nothing is conditional; there are no parts and no run-in labels. Its manuscript has no paragraph in the `Section` style. |

**The cover of a plain specimen** is in its package and its EPUB, and not in its manuscript: a cover has no style, so in a manuscript it could only be a code and a picture. It stands beside the manuscript instead, as a house of this kind hands a cover over with a book: its image, and its description, which is the image's text alternative (`docs/conversion-spec.md` §8).

An entry the plain form cannot place without a code (a section with no heading, a house's own group) is reported when the specimen is made, so a house either switches the entry off or takes the full form. The form is the child's when it states one, else its parent's (§8); a profile that states none, and whose parents state none, has the full form, and its content address is what it was before the field existed.

## 7. What is not in the profile

Three things a reader might look for here live elsewhere, each with the thing it governs:

| Question | Where |
|---|---|
| Who may override a finding, whether overrides expire, what a vendor sees of them | `audit.overrides` (§9), beside the determination policy and the override vocabulary |
| The unit of an EPUB content document (one per top-level section, by split rules, as authored), and every other rendering choice | the target's file: `targets` names `epub` and the vendor targets, and each target's choices are in its own file |
| The level of a heading, a list or an index entry | nowhere: it is the depth in the document (§3.4); a list's Word style for each depth is in `levels` (§3.5), and a heading's is its own entry's (§3.1) |

A house with no parts disables `part` with a patch; the navigation document nests chapters under the part that contains them. The profile states what things are, what the package must say, what the house ships with and how it composes; judgement about findings is the profile's `audit` section and rendering choices are the targets'.

## 8. `extends` and resolution

```yaml
extends: { path: ../base/base.yaml }                      # developing: relative to this file
extends: { path: ../base/base.yaml, hash: 4bb65b…ebd0c }  # released: the path says where, the hash says what
extends: { hash: 4bb65b…ebd0c }                           # released, no checkout: from the archive or a release directory
```

A parent by path is loaded relative to the child file. A parent by path **and** hash is loaded by path and refused if its resolved content address is not the hash, so a pinned profile stays readable from a checkout and a changed parent is caught rather than used. A parent by hash alone is found in a registry an implementation fills (from its archive, say) or, failing that, in a release directory of `<hash>.yaml` files, such as the standard's `profiles/releases/`, each a released profile named by its content address, and the file's resolved content address is checked against the hash asked for. The same three forms apply to `layers`. No one types a hash: releasing the profile adds it beside the path. The chain may be any depth (base, group core, imprint); a cycle is an error.

Resolution merges the child over the resolved parent, section by section:

| Section | Merge rule |
|---|---|
| `vocabulary` | by `name`: a child entry replaces the parent's entry of the same name, whole; entries the child does not mention are kept; a new name is added |
| `vocabulary_patches` | applied after `vocabulary`: each patch names a parent entry and changes only the fields it gives; `xhtml`, `style` and `structure` merge by field, and an attribute or field set to `null` is removed; `levels` merge by level number, field by field within a level, and a level set to `null` is removed, which only the deepest may be; `assertions` merge by id; `disabled: true` disables the entry (it is kept, never deleted); a patch naming an entry the parent lacks is an error |
| `metadata_policy.required`, `.prohibited` | by `id`, as `vocabulary` |
| `metadata_patches` | as `vocabulary_patches`, by `id`, over `required` and `prohibited` |
| `audit.checks` | by `id`, as `vocabulary` |
| `audit.tool_severity_map` | by tool and native word: a child mapping replaces the parent's, else is added |
| `audit.determination.must_review`, `audit.override_vocabulary` | union of the parent's set and the child's, then less the ids the child names in `audit.determination.must_review_disabled` and `audit.override_vocabulary_disabled`; disabling an id the parent's set lacks is an error, as is naming one id both in a set and in its disabled list; the resolved profile keeps the disabled ids listed, as it keeps a disabled entry, and a child enables one again by naming it in the set |
| `audit.determination.isbn` | the child's when set, else the parent's; `required` is the default and counts as not set, so a child cannot make a parent's `optional` required again |
| `audit.overrides` | the child's when set, else the parent's |
| `check_patches` | as `vocabulary_patches`, by `id`, over `audit.checks` |
| `metadata_policy.guidance` | appended |
| `grammar.house` | the child's when set, else the parent's |
| `stylesheets.house`, `.vendor` | the child's when set, else the parent's |
| `templates.base_styles`, `.default_base_style` | the base styles by `name`: a child's replaces the parent's of that name, else is added; the default is the child's when set, else the parent's (§5.1) |
| `templates.word`, `.indesign` | the file (path and hash) is the child's when set, else the parent's; `shortcuts` merge by style and `macros` by name, the child's replacing the parent's of the same key, and `extra_styles` is the union, so a house keeps the base's shortcuts and adds its own |
| `targets`, `conditions` | by `name`: a child entry replaces the parent's, else is added |
| `generated` | field by field: each field the child states replaces the parent's (a list whole), and the rest are the parent's |
| `specimen` | `form` is the child's when it states one, else the parent's |
| `assertions` (profile level) | by `id`, as vocabulary entries; an entry's assertions travel with the entry |
| `value_sets` | by name; a child's set replaces the parent's whole, and a set named `null` is removed, which is an error while any entry still names it |
| `namespaces` | by prefix; a child adds prefixes and may not rebind or remove one of the base's, nor remove one that anything in the resolved profile still uses |
| `description` | the child's when set, else the parent's |
| `layers` | applied in order after the parent and before the child's own sections, each with the rules above; consumed |
| `name`, `version` | the child's |

Replacement and patching are kept apart on purpose. An entry in `vocabulary` is whole: it has its required fields, and it replaces the parent's entry of that name entirely, assertions included. A field-level change is asked for explicitly, by putting it in `vocabulary_patches`, where every field is optional and `name` is the key, so a partial entry is never mistaken for a whole one and the schema can say which fields an entry requires:

```yaml
vocabulary_patches:
  - name: chapter
    severity: warning          # one field changed; xhtml, kind, style and assertions kept
  - name: table
    xhtml: { role: null }      # one attribute no longer required; the rest of xhtml kept
  - name: pagebreak
    disabled: true             # disables pagebreak in the house profile
metadata_patches:
  - id: language
    text: "en-GB"
```

**Taking an id out of a union set.** The must-review set and the override vocabulary are sets of ids, not entries, so they have no `disabled`; a child takes an id out by naming it in the set's removal list, which applies after the union. An imprint over Book Production Press, whose resolved must-review set is `[cover.pixels.min, fig.image.pixels, table.as-text]`:

```yaml
name: an-imprint
version: 0.1.0
extends: { path: ../book-production-press/book-production-press.yaml }
audit:
  determination:
    must_review: [cover.dpi]                  # added to the parent's set
    must_review_disabled: [fig.image.pixels]  # disabled from it
  override_vocabulary_disabled: [vendor-limitation]
```

resolves to `must_review: [cover.pixels.min, table.as-text, cover.dpi]` (the parent's ids in their order, then the child's additions, less the disabled) with `must_review_disabled: [fig.image.pixels]` beside it, and to the base's override vocabulary without `vendor-limitation`, which is listed as disabled. Disabling names only what the parent's resolved set holds, so a typo is an error rather than a line that does nothing, and an id named in both lists is an error rather than a question of which list wins. This is the one mechanism of `disabled: true` in the shape a set of bare ids allows: the resolved profile keeps what was turned off in view, a grandchild turns an id back on by naming it in the set, and a profile that disables nothing resolves to the hash it would have had if the lists did not exist.

**Layers.** A profile may apply fragments between its parent and its own sections:

```yaml
extends: { hash: … }
layers:
  - { name: gca, path: ../certifiers/gca-2025-10.yaml }     # by hash at release
```

A layer file has the shape of a child profile (its own `name`, `version` and description; entries, patches, metadata rules, guidance, assertions, conditions, targets) but no `extends` and no `layers` of its own, because its parent is whichever profile includes it, and none of what a house alone decides (`grammar`, `stylesheets`, `templates`). Layers apply in order, each merged over the result so far by the rules above, and the house's own sections apply last, so the house can still patch what a layer added, take out of a union set what a layer put in, or put back what a layer took out. The resolved profile records the layers applied as `name version`; the content hash is over the result, so removing a layer changes the hash of every house that used it, which is what should happen when a certifier's rules are dropped.

Three consequences follow. A child never deletes a parent entry silently: it disables it with a patch, the entry stays in the resolved profile, and patching a name the parent does not have is an error, so a typo cannot pass as a disablement. A profile with no `extends` may carry no patches and no removals. The resolved profile has no `extends`, no patches and no removal lists (they are consumed) and carries its `lineage`, the chain of names from the base to the house.

The content hash is taken over the resolved profile, so a house's hash changes when its parent changes, which is what pinning by hash is for: a house released against base `0.3.0` keeps producing identical results until it chooses to move.

## 9. The audit section

The profile's rules so far are data that any validator runs as written: metadata rules, assertions, structure. The rest of the audit is checks implemented in code, EPUBCheck, Ace and the audit's own checks on covers, navigation, images and tables, and how every finding, from either source, is judged. That is the `audit` section. It is part of the profile, so one content address covers everything a title was checked against, it merges under `extends` by id like everything else, it is patched with `check_patches`, and a layer may carry it, so a certifier's layer can raise a check's severity.

```yaml
audit:
  checks:                               # the checks implemented in code, tuned here
    - id: nav.toc.present
      purpose: A nav document with a toc nav exists and is in the manifest.
      citation: EPUB 3.3 Packages §5.7.1
      parameters: { }                   # what the check takes; replaced whole by a patch
      severity: failure
      fixtures: { failing: …, passing: … }   # the pair that proves the check, when proven
  tool_severity_map:                    # each tool's own words to the one vocabulary
    - { tool: epubcheck, from: ERROR, to: failure }
    - { tool: ace, from: serious, to: failure }
  determination:
    must_review: [cover.pixels.min]     # warnings on these make a title conditional rather than clean
    isbn: required                      # required (the default) | optional: whether a submission must have an ISBN
  override_vocabulary: [false-positive, accepted-risk, house-exception, vendor-limitation]
  overrides:                            # who may override, and for how long
    roles: [production]                 # who may record an override
    expires_after_days: null            # none means no expiry
    vendor_visibility: exists           # exists | none | full
check_patches:                          # a house changes one field of a base check
  - id: cover.pixels.min
    severity: failure
```

Every check has a stable id, present on every finding it produces, a purpose, a public citation (a house check cites the house's style guide) and the pair of fixtures that must and must not produce the finding. For the base, each check is specified in the standard's `checks/<id>/` catalogue, with its fixtures, precisely enough for any implementation to implement it: conformance is defined by the catalogue, and any audit that runs the checks is one implementation of it. Assertion ids (§3.7) and check ids share one space. The base's audit section works with no house profile at all, because a publisher's first contact with the audit is on their existing files.

The determination is a function of every finding of the audit (the validator's, EPUBCheck's, Ace's and the checks') and this section: `failed` when any finding is a failure; `conditional` when none is but a warning comes from a rule in `must_review`; `clean` otherwise; `error` when any part of the audit did not run, since then nothing is known. A submission has the ISBN it names, or, when it names none, the one its package states in any of its identifiers (the unique identifier or another). `isbn: required` makes a submission with neither `failed` (`det.isbn.missing`); with `optional` it may have none. Either way an ISBN the submission names must have a valid check digit (`det.isbn.invalid`) and must be one the package states when it states any (`det.isbn.mismatch`); a package that states none is a warning (`det.isbn.absent`). An override in force removes the findings it matches before the determination is made.

## 10. Reading and validating a profile

- **The schema.** [`profiles/profile.schema.json`] (`../profiles/profile.schema.json` in the standard) is the JSON Schema of a profile document. An editor with JSON Schema support (VS Code with the YAML extension, for one) validates a profile as it is typed when the schema is associated with the file; the profiles in this repository associate it with a first line, `# yaml-language-server: $schema=../profile.schema.json`, which as a comment changes nothing in the profile.
- **Reading a profile.** A tool that reads a profile loads it (YAML or JSON), validates it against the schema and the rules of §3.8, and resolves it through its parents and layers (§8); it reports every problem with its file, line and column, one per line, rather than stopping at the first. Its identity is the content address of §1.
- **The examples.** `profiles/base/base.yaml` is the base; `profiles/book-production-press/book-production-press.yaml` is a house profile that extends it by path, switches off the entries a plain nonfiction book does not use, mends the four entries that named one of them, adds two metadata rules, and sets its own stylesheet and template.
- **The semantics query.** The profile answers, for an element in its context, the entry it is and the attributes it carries (§3.3), and for an element, every entry it may carry; the Word and InDesign style of an entry; and the metadata policy a package must meet.
- **What follows from a profile.** The grammar's class lists (`grammar/classes.rnc`) and Schematron (`grammar/schematron/base.sch`), the Word template's style manifest, and the documents marked generated in [`README.md`] (`README.md` in the standard). In the standard's own repository these are produced by tool and each names in its first line the profile it follows from; a house may make its own by hand, provided they say what its profile says.

## 11. Field index

| Path | Type | Required | Section |
|---|---|---|---|
| `name` | string | yes | §2 |
| `version` | string | yes | §2 |
| `extends.{path,hash}` | string | neither, either or both | §8 |
| `description` | string | no | §2 |
| `vocabulary[].name` | string | yes | §3 |
| `vocabulary[].kind` | enum | yes | §3.2 |
| `vocabulary[].description` | string | no | §3 |
| `vocabulary[].within` | entry name | no | §3.1, §3.3 |
| `vocabulary[].xhtml.element` | string | all but a `heading` | §3.3 |
| `vocabulary[].xhtml.labelled` | boolean | no | §3.3 |
| `vocabulary[].xhtml.<attribute>` | string (a regular expression), list of strings, `{ set }`, or `true` (`class` a literal) | no | §3.3 |
| `value_sets.<name>.{citation,values,pattern}` | string, list of strings, string | `citation`, and one of `values` or `pattern` | §6 |
| `namespaces.<prefix>` | URI | the base's six, in the base | §5 |
| `vocabulary[].style.feature` | string | on a container that an entry is `within` | §3.1 |
| `vocabulary[].style.{role,modifier,outline_level,word,indesign}` | string, string, integer, string, string | `role` on a member; `outline_level` on a `heading`; `indesign` alone on a `cell`, and for an `object`'s object style | §3.1 |
| `vocabulary[].style.based_on` | base style name | no | §3.1, §5.1 |
| `vocabulary[].structure.{allowed,required,heading,nav}` | see §3.4 | no | §3.4 |
| `vocabulary[].levels.<1-9>.{number,text,style}` | see §3.5 | `style`, `text` | §3.5 |
| `vocabulary[].severity` | enum | no | §3.6 |
| `vocabulary[].assertions[].{id,test,parameters,message,severity,citation,disabled}` | see §3.7 | `id`, `test`, `message`, `severity`, `citation` | §3.7 |
| `vocabulary[].disabled` | boolean | no | §8 |
| `vocabulary_patches[].name` | string | yes | §8 |
| `vocabulary_patches[].*` | every entry field, optional, plus `disabled` | no | §8 |
| `metadata_patches[].id` | string | yes | §8 |
| `metadata_patches[].*` | every rule field, optional, plus `disabled` | no | §8 |
| `audit.checks[].{id,purpose,citation,parameters,severity,fixtures,disabled}` | see §9 | `id`, `purpose`, `citation`, `severity` | §9 |
| `audit.tool_severity_map[].{tool,from,to}` | string, string, enum | all | §9 |
| `audit.determination.must_review` | list of ids | no | §9 |
| `audit.determination.must_review_disabled` | list of ids | no | §8 |
| `audit.override_vocabulary` | list of strings | no | §9 |
| `audit.override_vocabulary_disabled` | list of strings | no | §8 |
| `audit.overrides.{roles,expires_after_days,vendor_visibility}` | list, integer, enum | no | §9 |
| `check_patches[].{id,parameters,severity,disabled}` | see §8 | `id` | §8 |
| `assertions[].{id,context,test,parameters,message,severity,citation,disabled}` | see §3.7 | `id`, `context`, `test`, `message`, `severity`, `citation` | §3.7 |
| `metadata_policy.required[]`, `.prohibited[]` | rule: `id`, `element`, `attributes`, `text`, `citation`, `tool_conditions`, `severity`, `reason`, `disabled` | `id`, `element`, `citation` | §4.1 |
| `metadata_policy.guidance[].{source,version,date,url}` | string | `source`, `date` | §4.2 |
| `grammar.house.{path,sha256}` | string | `path` | §5 |
| `stylesheets.{house,fonts,vendor}.{path,sha256,version}` | string | `path` | §5 |
| `templates.base_styles[].{name,based_on}` | string, base style name | `name` | §5.1 |
| `templates.default_base_style` | base style name | no | §5.1 |
| `templates.{word,indesign}.{path,sha256,extra_styles,shortcuts,macros}` | string, string, lists | `path` | §5 |
| `targets[].{name,path,version}` | string | `name`, `path` | §6 |
| `conditions[].{name,kind,description}` | string, enum, string | `name`, `kind` | §6 |
| `generated.words.{back_to_note,back,skip_the,description_of}` | string | no; the base states each | §6.1 |
| `generated.contents.{depth,body,closing}` | integer, list of `epub:type`s, list of `epub:type`s | no; the base states each | §6.1 |
| `generated.index.{sort,run_in,letter_heads,ignored}` | enum, boolean, boolean, list of strings | no; the base states each | §6.1 |
| `specimen.form` | enum: `full`, `plain` | no; `full` where none is stated | §6.2 |
| `layers[].{name,path,hash}` | string | `name` and `path` or `hash` or both | §8 |
