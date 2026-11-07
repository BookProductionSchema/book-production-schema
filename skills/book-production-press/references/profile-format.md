<!-- Generated from book-production-press 0.2.0 and the standard's `docs/profile-format.md`; regenerate, do not edit. -->

# The profile format

*The grammar of a Book Production Schema profile document: what a profile is, every field it may carry, how a house profile layers on the base, and how a profile is validated and identified. This is the narrative reference, checked by hand against the generated field-by-field reference, [`profile-fields.md`](profile-fields.md), at each base release. The profile's JSON Schema, [`profiles/profile.schema.json`] (`../profiles/profile.schema.json` in the standard), states every field and its type exactly; where this document and the schema differ, the schema is right and this document is corrected.*

## 1. What a profile is

A profile is one YAML data file (or JSON, which is equivalent) that states a house's vocabulary and its meaning, the metadata policy, the stylesheets and templates by identity, the rendering targets and the conditions vocabulary. The base profile, `profiles/base/base.yaml`, is the standard's own. A house profile `extends` the base and changes only what the house needs; an imprint extends a group core the same way.

A profile does not try to be the grammar. The grammar (RELAX NG with Schematron) owns what may contain what; the profile owns the vocabulary and its meaning, and the grammar's class-choice lists are generated from it, so a class is added in one place.

A profile is content-addressed: its identity is the SHA-256 of the RFC 8785 canonical JSON of the *resolved* profile (every ancestor merged in). Two profiles that resolve to the same content have the same hash, whether written in YAML or JSON and whatever the key order. A house pins its parent by that hash at release and by path during development.

Keyed lists follow one rule: a thing has a `name` (an entry, a target, a condition, a profile), used as a name in a section code, a style group or the editorial guide; a rule has an `id` (a metadata rule, an assertion, a check), cited by every finding it produces. Assertion ids and check ids share one space, since both appear on findings.

Every field is listed below. Unknown fields are an error, not a warning: the loader denies unknown keys at every level, so a misspelt key is caught at load time with its line and column.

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
conditions: [ … ]                # §6
layers: [ … ]                    # §8: fragments applied between the parent and this profile (a certifier's rules)
asserts: [ … ]                   # §3.6: assertions with their own context
vocabulary_patches: [ … ]        # §8: field-level changes to the parent's entries, by name
metadata_patches: [ … ]          # §8: field-level changes to the parent's metadata rules, by id
audit: { … }                     # §9: the checks implemented in code, and how findings are judged
check_patches: [ … ]             # §8: field-level changes to the parent's checks, by id
```

Every section other than `name` and `version` may be omitted; an omitted section means "as the parent says", or empty for the base.

## 3. The vocabulary

`vocabulary` is the vocabulary of the content documents: the canonical XML of a publication is XHTML with the `bps:` production namespace ([`extensions.md`](extensions.md)), so `element` and `class` are the XHTML element and class that carry each entry. One entry is one meaning: the element and class that carry it, its semantic attributes, how each authoring tool spells it, and the structural constraints the audit checks.

```yaml
- name: figure                               # required: stable key; what a child overrides by; the section code for a section
  element: figure                            # required: the element in the canonical XHTML
  class: null                                # optional: the class, when the element alone is not enough
  kind: object                               # required: paragraph | character | section | list | table | cell | object (§3.2)
  description: A figure with its caption.    # plain language
  meaning:                                   # the semantic attributes processors write on the element (§3.5)
    epub_type: null                          #   the epub:type value, if any
    role: null                               #   the ARIA or DPUB-ARIA role, if any
  style: { feature: Figure, role: Caption }  # the style name as three parts (§3.1)
  css: null                                  # { selector, rule? } or a reference into the master stylesheet
  structure:                                 # §3.3
    list_membership: loi
    required_children: [figcaption]
  severity: failure                          # notice | warning | failure: how the audit treats a violation
  weight: null                               # weight in measurement
  asserts: [ ]                               # Schematron assertions with this entry as their context (§3.6)
  disabled: false                            # set through a patch (§8); a disabled entry is kept, never deleted
```

`name`, `element` and `kind` are required.

### 3.1 The style name

A style name is held as three parts, **feature**, **role** and **modifier**, and each carrier's spelling is generated from them, because the same pair was spelled four ways across the tools in the earlier systems.

| Parts | Word and InDesign (`tool_name`) | XHTML class (`class_name`) | Enclosing element's class (`feature_class`) |
|---|---|---|---|
| `{ role: Body }` | `Body` | `body` | none |
| `{ role: Body, modifier: First }` | `Body First` | `body-first` | none |
| `{ feature: Case Study, role: Title }` | `Case Study Title` | `title` | `case-study` |
| `{ feature: Box, role: Text, modifier: First }` | `Box Text First` | `text-first` | `box` |

In XHTML and CSS the feature is not repeated on every paragraph: it is the class of the enclosing element, and the paragraph carries role and modifier only, so `Box Text First` is `aside.box > p.text-first` and the stylesheet nests. This is the base rule (the pattern of the business-book publisher's stylesheet); a house whose stylesheet wants the feature repeated on each class is a parameter to add when one asks.

`feature` is the apparatus the style belongs to (a box, a case study, a figure) and is empty for body text; `role` is the part within it (Title, Body, Caption); `modifier` distinguishes variants (First, Continued). Only `role` is required. For a `section` the style is the paragraph style that opens it, and the section's heading carries that style's class: `Chapter Title` opens `section.chapter`, whose heading is `h1.title` (the element is the depth, the class is the style); `Head A` opens an interior `section.section` whose heading is `h2.head-a` or deeper. For an `object` the style is the paragraph style of its caption. A feature names the class of a section or object entry: `Box` is `aside.box`, `Copyright` is `section.copyright`, `Figure` is `figure.figure`. A house that does not adopt the three-part naming writes the whole style name in `role` and leaves the other parts empty; the generated spellings are the same, and only the grouping of styles by feature is lost.

### 3.2 Kind

`kind` says what kind of thing the entry is, named as editors and typesetters name it, independent of the carrier. Each carrier's style type follows from it, so a profile never names a program's style menu, and the Word marking follows from it too:

| `kind` | What it is | Word | InDesign | XHTML |
|---|---|---|---|---|
| `paragraph` | a paragraph-level run of text, or a container of one paragraph | paragraph style | paragraph style | block element and class |
| `character` | a span within a paragraph | character style | character style | inline element and class |
| `section` | a container of paragraphs that Word has no element for | the opening paragraph's composed style, or a code in its own paragraph named by the entry's `name`, or a section break | the opening paragraph style | `section`, `aside`, `nav`, `blockquote`, `div` and class |
| `list` | numbering or bullets shared by paragraphs | numbering style | a named list the paragraph styles refer to | `ol`, `ul` and class |
| `table` | a whole table | table style | table style | `table` and class |
| `cell` | cells within a table | the conditional parts of a table style (header row, first column and so on); no style of its own | cell style | `th`, `td` and class |
| `object` | a frame, image or box as an object | the caption's paragraph style | object style, with the caption's paragraph style | `figure`, `img` and class |

**Sections.** The profile does not say how a house marks its sections, because that is a fact about a manuscript, not about a section type: the same house's freelancers will open a chapter with the `Chapter Title` style, with a `<chapter>` code and with a Word section break, and the converter recognises all three, a code taking precedence over a composed style and a composed style over a section break. The profile carries only what each approach consumes: the opening paragraph style (`style`) and the section code, which is the entry's `name`. The template carries what all three need: the composed styles, a `Section` style for code paragraphs, and the outline levels.

The element does not decide whether an entry is a section; the kind does. The base's extract (`blockquote`, kind `paragraph`, style `Extract`) is one paragraph in Word, identified by its paragraph style alone and wrapped in the element by the converter; a house's multi-paragraph excerpt (`blockquote`, kind `section`) is opened and closed in the manuscript. An entry of kind `section` whose element cannot contain paragraphs is an error in the profile, which generating the grammar reports. An entry that needs two kinds, a box as a `section` whose text is `paragraph`, is two entries, which is how the base treats `box` and its `Box Text` paragraphs. Generating a template emits a style for each kind the carrier has and skip the rest: Word gets no style for `cell`, and InDesign attaches a `list` to the paragraph styles that use it rather than emitting a style.

### 3.3 Structure

`structure` carries what the audit checks and the grammar generator reads for this entry:

| Field | Type | Meaning |
|---|---|---|
| `parents` | list of entry names | allowed parents; empty means unconstrained here |
| `required_children` | list of entry names | entries that must appear inside |
| `forbidden_children` | list of entry names | entries that must not appear inside |
| `allowed_children` | list of entry names | the only entries that may appear directly inside, beside the section head or a figure's caption: the grammar generator writes the entry its own content model (`bps.entry.copyright`, chosen by the entry's class), and a Schematron rule names the stray child. Only on a block container (`section`, `aside`, `nav`, `div`, `blockquote`, `figure`) with a class; never beside `forbidden_children`; a superset of `required_children` |
| `heading_level` | integer | outline depth where the element is a heading; depth, not visual class |
| `outline_level` | integer, 1 to 9 | on a section: the outline level of its opening style in a manuscript (1 for a chapter title, 2 for the first interior head), which a template sets on the style and the converter reads back as depth when nothing else marks the section; defaults to `heading_level`, else 1 with no `parents`, else one more than the first parent's |
| `labelled` | boolean | the entry must carry `aria-label` or `aria-labelledby` |
| `list_membership` | `loi` \| `lot` \| `none` | membership of a generated list (illustrations, tables) |
| `table_kind` | `data` \| `layout` | where the element is a table; the audit flags `layout` |
| `headings` | `continue` \| `restart` | for a container of paragraphs such as boxed matter: whether heading levels inside it continue from the surrounding section (the DAISY Knowledge Base's recommendation, the default) or restart |

All of `structure` is optional. Names in `parents` and the children lists are entry names, not element names, so a constraint survives a house renaming its classes.

### 3.4 Severity and weight

`severity` is the one vocabulary every finding uses:

| Severity | Effect |
|---|---|
| `notice` | informational; never affects the determination |
| `warning` | must be reviewed where the house says so; makes a title `conditional` |
| `failure` | blocking; makes a title `failed` |

`weight` is the entry's weight in measurement. Both are optional; a check in the audit section (§9) carries its own.

### 3.5 Meaning

`meaning` holds exactly the semantic attributes a processor writes on the element and the audit expects to find there, each drawn from a published vocabulary:

| Field | Vocabulary | Status |
|---|---|---|
| `epub_type` | EPUB 3 Structural Semantics Vocabulary 1.1 | still part of EPUB 3.3, not deprecated; reading systems act on a few values (`noteref` and `footnote` for pop-up notes, `pagebreak` for page lists); some values in the vocabulary are themselves deprecated |
| `role` | WAI-ARIA and DPUB-ARIA 1.1 | what assistive technology reads; the W3C's authoring guide maps `epub:type` values to roles and recommends `role` for accessibility |

A house that does not want `epub:type` written leaves it empty in its profile; the base carries both where both exist. The plain-language description of an entry is `description`, at the entry level, not part of `meaning`.

### 3.6 Assertions

Everything the grammar cannot state is Schematron, and the profile is where Schematron is written. An assertion is one rule: an XPath 3.1 test that must hold, the message a reader sees when it does not, a severity, a citation and a stable id. On an entry, the context is the entry's element and class and is not written; at the profile level (§2, `asserts`), the assertion carries its own `context`.

```yaml
- name: footnote
  element: aside
  class: footnote
  kind: paragraph
  asserts:
    - id: note.backlink
      test: "(.//a)[1][contains-token(@role, 'doc-backlink')]"
      message: A note's first link is a backlink to its reference.
      severity: failure
      citation: DPUB-ARIA 1.1 doc-backlink; DAISY Knowledge Base html/notes
```

```yaml
asserts:
  - id: struct.lang.document
    context: "/h:html"
    test: "exists(@lang) and @lang = @xml:lang"
    message: The document declares its language in lang and xml:lang, equal.
    severity: failure
    citation: EPUB 3.3 Content Documents §2.4.3; WCAG 2.2 3.1.1
```

**Parameters.** What a house may tune in an assertion is a parameter beside its test, never a constant inside it. `parameters` maps a variable name to a string, a number, a boolean, a list of them (an XPath sequence) or a map of them by string key (an XPath map, whose values may be lists); the test reads each as `$name`, and the generator writes each as a Schematron `let` in the assertion's rule, so the Schematron a house generates carries the house's values. A house that tunes a base assertion restates it whole under its id, with its own parameters.

```yaml
asserts:
  - id: table.skip-link
    context: "h:table"
    parameters: { class: table-skip, text: Skip the table }
    test: "… $b/preceding-sibling::*[1][self::h:p][contains-token(@class, $class)]/h:a[normalize-space(.) = $text] …"
    message: A skip link with the profile's text comes just before a data table and targets the element just after it.
    severity: warning
    citation: DAISY Knowledge Base html/tables (skip links); WCAG 2.2 2.4.1 (bypass blocks)
```

A constraint an entry can state for itself is stated on the entry, not as a profile-level assertion over every element of its kind: labelling is `structure.labelled`, from which the generator writes one rule per entry (`vocab.chapter.labelled`), so one missing label is one finding with one id. Profile-level assertions are for what crosses entries: the document's language, heading sequence, the uniqueness of labels.

The grammar generator emits one Schematron rule per assertion and per `structure` field, with the id, severity and citation carried as rule properties, so a finding from the validator names the rule the way every other finding does and the audit section (§9) can list it as must-review. The base's own constraints are written this way, in `base.yaml`, each with its check-catalogue id and public citation; a house adds its own with a citation to its style guide. Ids are unique across the resolved profile, a profile-level assertion must have a context and an entry's must not, and the generator rejects a test that does not parse. A child overrides a base assertion by restating its id and disables one with `disabled: true`, as with entries.

**The rules generated beside the assertions.** The generator also writes one rule for each `meaning` and each `structure` field of each active entry, with the id `vocab.<entry>.<aspect>`, the entry's severity (failure when it sets none), a citation, and the catalogue check it belongs to as a property: `meaning` (`struct.semantics.required`), `parents`, `required-children` and `forbidden-children` (`struct.grammar`), `heading-level` (`struct.heading.sequence`), `labelled` (`struct.section.labelled`), `list-membership` (`nav.loi-lot.required`: a member carries an id for the list to point at) and `table-kind` (`table.data-vs-layout`). `headings` is read by the heading assertions rather than generating a rule. A finding from a generated rule names the entry, so `vocab.chapter.meaning` says which entry's meaning is missing.

**Namespaces.** Schematron has no default namespace, so XPath in an assertion names XHTML elements with the prefix `h`: `h:section`, `.//h:a`. The other prefixes bound for every assertion are `epub` (`http://www.idpf.org/2007/ops`, for `@epub:type`), `bps` (`https://bookproductionschema.org/ns`), `m` (MathML) and the standard `xs`, `xml`. The context the generator writes for an entry uses the same prefixes: `h:aside[contains-token(@class, 'footnote')]`.

What this does not allow, deliberately: a house cannot ship a hand-written Schematron file. Generated rules keep ids, severities and citations in the profile with the rest of the house's knowledge, and keep the audit able to explain every finding by rule id.

### 3.7 What the validator enforces

The vocabulary has principles a profile must keep ([`vocabulary-principles.md`] (`vocabulary-principles.md` in the standard) §1). Those that are properties of the profile are checked every time a profile is validated and resolved, and every problem is reported, one per line; those that are properties of a document are assertions in the base (§3.6) and run on every document.

| Rule | Why |
|---|---|
| Entry names are unique | a name is a key and a section code |
| No entry's element is `h1` to `h6` | a heading's element is its depth; the section entry carries the heading's style |
| A `section` entry's element contains paragraphs: `section`, `aside`, `nav`, `blockquote`, `div`, `li`, `bps:unit` | a section is a container |
| `heading_level` is on a `section` entry and between 1 and 6 | it is the depth of that section's heading |
| A `paragraph`, `character` or `list` entry's class is its style's class (role and modifier, hyphenated) | one spelling, generated |
| A style's feature names the class of a `section` or `object` entry | the feature is the enclosing element |
| No two active entries share a style name, and no two share a feature and class within one kind of style | a composed class maps one to one to a Word and an InDesign style |
| Names in `structure` are entries; none is both required and forbidden | constraints survive a house renaming its classes |
| A styled `character` entry requires no styled `character` child | spans do not nest; generated spans (a number around its ordinal) have no style and may group |

A disabled entry is kept but takes no part in the one-to-one rules, so a house that disables an entry may reuse its style name.

## 4. The metadata policy

```yaml
metadata_policy:
  required:
    - id: language                      # required: stable key; what a child overrides by
      element: dc:language              # required: the element, with prefix
      attributes: { }                   # attributes the element must carry; each value a regex matched in full
      text: null                        # a regular expression the text must match in full
      citation: EPUB 3.3 §3.4.3         # required: the public specification or guidance cited
      since: null                       # the guidance version and date the rule was taken from
      tool_conditions: [ ]              # tool versions the rule is conditional on, such as "epubcheck >=5.0"
      severity: null                    # failure when not set; a specification's SHOULD is a warning
      reason: null                      # why the rule exists, in a sentence (every prohibition has one)
      disabled: false                   # set through a metadata patch (§8)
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
  house: { path: profiles/book-production-press/grammar/house.rnc, sha256: … }   # sha256 recorded beside the path
stylesheets:
  house:  { path: css/base.css, sha256: …, version: "bps-base.css 0.2.0 2026-11-02" }   # sha256 and version written when it is built
  fonts:  { path: css/fonts.css }   # the @font-face declarations, separate so a house may drop them
  vendor: null                 # one additional vendor stylesheet the house allows
templates:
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

**The house grammar.** The base grammar (`grammar/base.rnc`) includes `house.rnc`, the include point where a house adds the XHTML elements its vocabulary names that the base grammar lacks: `bps.house.flow` for block elements and `bps.house.inline` for inline ones, each `notAllowed` in the base. A house that adds such elements writes its own `house.rnc` by hand, under `profiles/<house>/grammar/`, defining them with their class patterns from the house's generated `classes.rnc` (Book Production Press's adds `pre`, `code` and `dfn`), and names it in `grammar.house`. It adds XHTML elements there and `bps:` tokens in its vocabulary, never `bps:` elements (`docs/extensions.md` §10). The house's `classes.rnc` and `schematron/house.sch` are generated beside it for the resolved profile, the base's entries and rules included, and a validation under the house composes the base's `base.rnc`, `bps.rnc` and `package.rnc` with the house's `classes.rnc` and `house.rnc` and runs the house's Schematron in place of the base's. Like a stylesheet, the file is named by path and identified by its SHA-256, which is recorded beside the path in development and pinned at release; a released profile names it by hash. Under `extends`, `grammar.house` is the child's when set, else the parent's, and a layer may not carry it. The base names none.

**The profile bundle.** A tool that checks a book may have no copy of the standard's repository, so the files a profile names by hash travel with it: the profile bundle is one zip of `profile.json`, the resolved profile, and `files/<sha256>` for every file the profile names with a hash (the house grammar, and the house, fonts and vendor stylesheets). A reader of a bundle refuses a file whose bytes do not hash to its name, and a bundle that lacks a file the profile names.

A Word template may carry **keyboard shortcuts** and **macros**. Shortcuts are stated per style in the profile; because Windows and Mac keys differ, a house that uses them gets two generated templates, one per platform, from the one manifest. A shortcut names a paragraph or character style of the manifest by its generated name, and its keys as modifiers then one key joined by `+`: `Ctrl`, `Alt` and `Shift` on either platform, `Opt` (or `Option`) and `Cmd` (or `Command`) on a Mac, and a letter, a digit or `F1` to `F24`; it needs `Ctrl`, `Alt` or `Cmd`, so that it never replaces typing, and no two shortcuts on a platform share their keys or their style. The manifest lists them, and the platform templates carry them as Word's key map customisations (the part `word/customizations.xml`, as Microsoft's MS-OI29500 and MS-OE376 specify it): `<house>-windows.dotx` and `<house>-mac.dotx`, beside the platform-neutral template `templates.word` names, which carries none. A check of a platform template against the profile reports a shortcut the template lacks (`word.shortcut.missing`) or binds to other keys (`word.shortcut.different`). Macros are listed by name and purpose so the editorial guide can teach them; the VBA itself lives in the macro-enabled template (`.dotm`), maintained by hand, and a check of the template against the profile reports a listed macro the template lacks. The base carries none until a working editor asks for one.

A stylesheet is identified by its SHA-256 and the version comment inside the file; the audit's stylesheet check compares the hash in the profile with the file in the package. **No one types a hash.** A profile in development references everything by path: the parent, the layers, the stylesheets, the templates. At release, tooling computes and writes the hashes (each stylesheet's, template's and house grammar's SHA-256, and `extends` and `layers` pinned by the content address of what the path resolved to), and the released profile is what the archive stores and the audit reads. A house editor edits paths; the hashes are the tool's record of what those paths meant on the day. A title may carry a stylesheet of its own that overrides the house's; that needs no permission in the profile, and the audit reports it and checks its selectors against the vocabulary like any other. The base and house stylesheets are authored in SCSS and compiled to plain CSS by a Sass compiler (`css/README.md`); the hash is taken over the compiled file, which is what the package carries. A vendor stylesheet and a per-title stylesheet are plain CSS. A template manifest names the file, its hash when pinned, and any style names the template must define beyond those generated from the vocabulary (`extra_styles`). The Word styles a profile implies are generated from the vocabulary's style names, so the template is checked against the profile rather than maintained beside it.

## 6. Targets and conditions

```yaml
targets:
  - { name: kindle, path: targets/kindle.yaml, version: null }
conditions:
  - { name: print,   kind: medium, description: Content that appears only in print. }
  - { name: digital, kind: medium, description: Content that appears only in digital renderings. }
```

A target is a vendor rendering target the house produces, pointing at the target's rule file in the standard repository. A condition is one token in the conditions vocabulary ([`extensions.md`](extensions.md) §3.1), matched whole and never as a substring; `kind` is `medium` (print against digital and the like), `edition` (an edition or translation) or `target` (a vendor rendering target). Both lists merge by name under `extends`.

## 7. What is not in the profile

Three things a reader might look for here live elsewhere, each with the thing it governs:

| Question | Where |
|---|---|
| Who may override a finding, whether overrides expire, what a vendor sees of them | `audit.overrides` (§9), beside the determination policy and the override vocabulary |
| The unit of an EPUB content document (one per top-level section, by split rules, as authored), and every other rendering choice | the target's file: `targets` names `epub` and the vendor targets, and each target's choices are in its own file |
| Whether heading levels inside boxed matter continue or restart | `structure.headings` on the entry (§3.3) |

A house with no parts disables `part` with a patch; the nav generator reads `structure.parents` for nesting. The profile states what things are, what the package must say, what the house ships with and how it composes; judgement about findings is the profile's `audit` section and rendering choices are the targets'.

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
| `vocabulary_patches` | applied after `vocabulary`: each patch names a parent entry and changes only the fields it gives; `structure` replaces whole; `asserts` merge by id; `disabled: true` disables the entry (it is kept, never deleted); a patch naming an entry the parent lacks is an error |
| `metadata_policy.required`, `.prohibited` | by `id`, as `vocabulary` |
| `metadata_patches` | as `vocabulary_patches`, by `id`, over `required` and `prohibited` |
| `audit.checks` | by `id`, as `vocabulary` |
| `audit.tool_severity_map` | by tool and native word: a child mapping replaces the parent's, else is added |
| `audit.determination.must_review`, `audit.override_vocabulary` | union of the parent's set and the child's, then less the ids the child names in `audit.determination.must_review_removed` and `audit.override_vocabulary_removed`; removing an id the parent's set lacks is an error, as is naming one id both in a set and in its removal list; the removal lists are consumed |
| `audit.determination.isbn` | the child's when set, else the parent's; `required` is the default and counts as not set, so a child cannot make a parent's `optional` required again |
| `audit.overrides` | the child's when set, else the parent's |
| `check_patches` | as `vocabulary_patches`, by `id`, over `audit.checks` |
| `metadata_policy.guidance` | appended |
| `grammar.house` | the child's when set, else the parent's |
| `stylesheets.house`, `.vendor` | the child's when set, else the parent's |
| `templates.word`, `.indesign` | the child's when set, else the parent's |
| `targets`, `conditions` | by `name`: a child entry replaces the parent's, else is added |
| `asserts` (profile level) | by `id`, as vocabulary entries; an entry's assertions travel with the entry |
| `description` | the child's when set, else the parent's |
| `layers` | applied in order after the parent and before the child's own sections, each with the rules above; consumed |
| `name`, `version` | the child's |

Replacement and patching are kept apart on purpose, the way `kustomize` keeps a resource apart from a patch. An entry in `vocabulary` is whole: it has its required fields, and it replaces the parent's entry of that name entirely, assertions included. A field-level change is asked for explicitly, by putting it in `vocabulary_patches`, where every field is optional and `name` is the key, so a partial entry is never mistaken for a whole one and the schema can say which fields an entry requires:

```yaml
vocabulary_patches:
  - name: chapter
    weight: 3.0                # one field changed; element, kind, style and assertions kept
  - name: pagebreak
    disabled: true             # the smallest patch there is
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
    must_review_removed: [fig.image.pixels]   # taken out of it
  override_vocabulary_removed: [vendor-limitation]
```

resolves to `must_review: [cover.pixels.min, table.as-text, cover.dpi]` (the parent's ids in their order, then the child's additions, less the removals) and to the base's override vocabulary without `vendor-limitation`. A removal names only what the parent's resolved set holds, so a typo is an error rather than a removal that does nothing, and an id named in both lists is an error rather than a question of which list wins. A grandchild that wants the id back adds it again. The removal lists are consumed like patches: the resolved profile and its content address never carry them, so a profile that names none resolves to the hash it would have had if the format had never had them.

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

The profile's rules so far are data the validator runs: metadata rules, assertions, structure. The rest of the audit is checks implemented in code, EPUBCheck, Ace and the audit's own checks on covers, navigation, images and tables, and how every finding, from either source, is judged. That is the `audit` section. It is part of the profile, so one content address covers everything a title was checked against, it merges under `extends` by id like everything else, it is patched with `check_patches`, and a layer may carry it, so a certifier's layer can raise a check's severity.

```yaml
audit:
  checks:                               # the checks implemented in code, tuned here
    - id: nav.toc.present
      purpose: A nav document with a toc nav exists and is in the manifest.
      citation: EPUB 3.3 Packages §5.7.1
      parameters: { }                   # what the check takes; replaced whole by a patch
      severity: failure
      weight: 3
      fixtures: { failing: …, passing: … }   # the pair that proves the check, when proven
  tool_severity_map:                    # each tool's own words to the one vocabulary
    - { tool: epubcheck, from: ERROR, to: failure }
    - { tool: ace, from: serious, to: failure }
  determination:
    must_review: [cover.pixels.min]     # warnings on these make a title conditional rather than clean
    isbn: required                      # required (the default) | optional: whether a submission names its ISBN
  override_vocabulary: [false-positive, accepted-risk, house-exception, vendor-limitation]
  overrides:                            # who may override, and for how long
    roles: [production]                 # who may record an override
    expires_after_days: null            # none means no expiry
    vendor_visibility: exists           # exists | none | full
check_patches:                          # a house changes one field of a base check
  - id: cover.pixels.min
    severity: failure
```

Every check has a stable id, present on every finding it produces, a purpose, a public citation (a house check cites the house's style guide) and the pair of fixtures that must and must not produce the finding. For the base, each check is specified in the standard's `checks/<id>/` catalogue, with its fixtures, precisely enough for any implementation to implement it: conformance is defined by the catalogue, and any audit that runs the checks is one implementation of it. Assertion ids (§3.6) and check ids share one space. The base's audit section works with no house profile at all, because a publisher's first contact with the audit is on their existing files.

The determination is a function of every finding of the audit (the validator's, EPUBCheck's, Ace's and the checks') and this section: `failed` when any finding is a failure; `conditional` when none is but a warning comes from a rule in `must_review`; `clean` otherwise; `error` when any part of the audit did not run, since then nothing is known. `isbn: required` makes a submission that names no ISBN `failed` (`det.isbn.missing`); with `optional` it may name none. Either way an ISBN the submission names must have a valid check digit (`det.isbn.invalid`) and must be one the package states when it states any (`det.isbn.mismatch`); a package that states none is a warning (`det.isbn.absent`). An override in force removes the findings it matches before the determination is made.

## 10. Reading and validating a profile

- **The schema.** [`profiles/profile.schema.json`] (`../profiles/profile.schema.json` in the standard) is the JSON Schema of a profile document. An editor with JSON Schema support (VS Code with the YAML extension, for one) validates a profile as it is typed when the schema is associated with the file; the profiles in this repository associate it with a first line, `# yaml-language-server: $schema=../profile.schema.json`, which as a comment changes nothing in the profile.
- **Reading a profile.** A tool that reads a profile loads it (YAML or JSON), validates it against the schema and the rules of §3.7, and resolves it through its parents and layers (§8); it reports every problem with its file, line and column, one per line, rather than stopping at the first. Its identity is the content address of §1.
- **The examples.** `profiles/base/base.yaml` is the base; `profiles/book-production-press/book-production-press.yaml` is a house profile that extends it by path, adds four entries and one metadata rule, and sets its own stylesheet and template.
- **The semantics query.** The profile answers, for an element and class, the entry's `meaning`, and for an element, every entry it may carry; the Word and InDesign style of an entry; and the metadata policy a package must meet.
- **What is generated from a profile.** The grammar's class lists (`grammar/classes.rnc`) and Schematron (`grammar/schematron/base.sch`), the Word template's style manifest, and the documents marked generated in [`README.md`] (`README.md` in the standard); each names in its first line the profile it is generated from.

## 11. Field index

| Path | Type | Required | Section |
|---|---|---|---|
| `name` | string | yes | §2 |
| `version` | string | yes | §2 |
| `extends.{path,hash}` | string | neither, either or both | §8 |
| `description` | string | no | §2 |
| `vocabulary[].name` | string | yes | §3 |
| `vocabulary[].element` | string | yes | §3 |
| `vocabulary[].class` | string | no | §3 |
| `vocabulary[].kind` | enum | yes | §3.2 |
| `vocabulary[].description` | string | no | §3 |
| `vocabulary[].meaning.{epub_type,role}` | string | no | §3.5 |
| `vocabulary[].style.{feature,role,modifier}` | string | `role` | §3.1 |
| `vocabulary[].css.{selector,rule}` | string | `selector` | §3 |
| `vocabulary[].structure.*` | see §3.3 (`parents`, `required_children`, `forbidden_children`, `allowed_children`, `heading_level`, `outline_level`, `labelled`, `list_membership`, `table_kind`, `headings`) | no | §3.3 |
| `vocabulary[].severity` | enum | no | §3.4 |
| `vocabulary[].weight` | number | no | §3.4 |
| `vocabulary[].asserts[].{id,test,parameters,message,severity,citation,disabled}` | see §3.6 | `id`, `test`, `message`, `severity`, `citation` | §3.6 |
| `vocabulary[].disabled` | boolean | no | §8 |
| `vocabulary_patches[].name` | string | yes | §8 |
| `vocabulary_patches[].*` | every entry field, optional, plus `disabled` | no | §8 |
| `metadata_patches[].id` | string | yes | §8 |
| `metadata_patches[].*` | every rule field, optional, plus `disabled` | no | §8 |
| `audit.checks[].{id,purpose,citation,parameters,severity,weight,fixtures,disabled}` | see §9 | `id`, `purpose`, `citation`, `severity` | §9 |
| `audit.tool_severity_map[].{tool,from,to}` | string, string, enum | all | §9 |
| `audit.determination.must_review` | list of ids | no | §9 |
| `audit.determination.must_review_removed` | list of ids | no | §8 |
| `audit.override_vocabulary` | list of strings | no | §9 |
| `audit.override_vocabulary_removed` | list of strings | no | §8 |
| `audit.overrides.{roles,expires_after_days,vendor_visibility}` | list, integer, enum | no | §9 |
| `check_patches[].{id,parameters,severity,weight,disabled}` | see §8 | `id` | §8 |
| `asserts[].{id,context,test,parameters,message,severity,citation,disabled}` | see §3.6 | `id`, `context`, `test`, `message`, `severity`, `citation` | §3.6 |
| `metadata_policy.required[]`, `.prohibited[]` | rule: `id`, `element`, `attributes`, `text`, `citation`, `since`, `tool_conditions`, `severity`, `reason`, `disabled` | `id`, `element`, `citation` | §4.1 |
| `metadata_policy.guidance[].{source,version,date,url}` | string | `source`, `date` | §4.2 |
| `grammar.house.{path,sha256}` | string | `path` | §5 |
| `stylesheets.{house,fonts,vendor}.{path,sha256,version}` | string | `path` | §5 |
| `templates.{word,indesign}.{path,sha256,extra_styles,shortcuts,macros}` | string, string, lists | `path` | §5 |
| `targets[].{name,path,version}` | string | `name`, `path` | §6 |
| `conditions[].{name,kind,description}` | string, enum, string | `name`, `kind` | §6 |
| `layers[].{name,path,hash}` | string | `name` and `path` or `hash` or both | §8 |
