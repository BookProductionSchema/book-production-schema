<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# The profile format: field reference

Every field of a profile document, as the profile's JSON Schema, [`profiles/profile.schema.json`] (`../profiles/profile.schema.json` in the standard), states it. The narrative reference, with the reasons and the merge rules, is [`profile-format.md`](profile-format.md).

## Profile

A house profile as authored (before `extends` resolution).

| Field | Type | Required | Description |
|---|---|---|---|
| `asserts` | list of [Assertion](#assertion) |  | Assertions that belong to no one entry, each with its own `context`. |
| `audit` | [Audit](#audit) |  | The audit section: the checks implemented in code and how findings are judged. |
| `check_patches` | list of [CheckPatch](#checkpatch) |  | Field-level changes to the parent's checks, by id. Empty after resolution. |
| `conditions` | list of [ConditionToken](#conditiontoken) |  | The conditions vocabulary: whole tokens, never substrings. |
| `description` | string |  | Plain-language description. |
| `extends` | [Extends](#extends) |  | The parent profile, if any. |
| `grammar` | [Grammar](#grammar) |  | The house's own grammar: its `house.rnc`, which replaces the base's include point. |
| `layers` | list of [LayerRef](#layerref) |  | Layers applied in order between the parent and this profile's own sections: a certifier's rules, or any shared fragment, each a profile file with no `extends` of its own. Empty after resolution. |
| `metadata_patches` | list of [MetadataPatch](#metadatapatch) |  | Field-level changes to the parent's metadata rules, by id. Empty after resolution. |
| `metadata_policy` | [MetadataPolicy](#metadatapolicy) |  | Required and prohibited package metadata, with citations and certifier guidance. |
| `name` | string | yes | The profile's name, such as `bps-base` or a house's slug. |
| `stylesheets` | [Stylesheets](#stylesheets) |  | The stylesheets the house uses and their identity hashes. |
| `targets` | list of [TargetRef](#targetref) |  | Vendor rendering targets the house produces. |
| `templates` | [Templates](#templates) |  | The Word and InDesign template manifests. |
| `version` | string | yes | The profile's version string (semantic version for the base). |
| `vocabulary` | list of [VocabularyEntry](#vocabularyentry) |  | The vocabulary: element and class carrying each meaning. |
| `vocabulary_patches` | list of [VocabularyPatch](#vocabularypatch) |  | Field-level changes to the parent's vocabulary entries, by name; explicit, so that a partial entry is never mistaken for a whole one. Empty after resolution. |

## Assertion

One Schematron assertion, carried in the profile so that every rule has its id, severity and citation beside the rest of the house's knowledge. The grammar generator emits one rule per assertion; a finding carries the id.

| Field | Type | Required | Description |
|---|---|---|---|
| `citation` | string | yes | The public specification or guidance this assertion enforces, or the house's own style guide for a house assertion. |
| `context` | string |  | The rule context (XPath), required on a profile-level assertion and not allowed on an entry's, whose context is the entry's element and class. |
| `disabled` | boolean |  | A child disables a base assertion with `disabled: true`. |
| `id` | string | yes | Stable id, unique across the resolved profile; the key for `extends` overrides. |
| `message` | string | yes | What a reader is told when it does not hold. |
| `parameters` | map |  | The values the test reads as variables (`$name`), so that what a house may tune is data beside the test, never a constant in it: a string, number or boolean, a list of them (an XPath sequence), or a map of them by string key (an XPath map). The Schematron states each as a `let` in the assertion's rule. |
| `severity` | [Severity](#severity) | yes | The severity of a finding. |
| `test` | string | yes | The test (XPath 3.1) that must hold for every node in the context. |

## Audit

The audit section. Everything here is a delta over the parent's, like the rest of the profile; a vendor target carries an audit delta the same way.

| Field | Type | Required | Description |
|---|---|---|---|
| `checks` | list of [Check](#check) |  | The checks implemented in code (EPUBCheck, Ace and the audit's own), tuned here. |
| `determination` | [DeterminationPolicy](#determinationpolicy) |  | How findings become a determination. |
| `override_vocabulary` | list of string |  | The reasons an override may give. Merged under `extends` as a union with the parent's. |
| `override_vocabulary_removed` | list of string |  | Reasons in the parent's override vocabulary that this profile takes out, after the union. Naming a reason the parent's vocabulary lacks, or one this profile also adds, is an error. Consumed by resolution: a resolved profile never carries it. |
| `overrides` | [OverridePolicy](#overridepolicy) |  | Who may override a finding, whether overrides expire, and what vendors see; the parent's when not set. |
| `tool_severity_map` | list of [ToolSeverityMapping](#toolseveritymapping) |  | How each tool's native severities map to the one vocabulary. |

## Check

One check in the catalogue.

| Field | Type | Required | Description |
|---|---|---|---|
| `citation` | string | yes | The public specification or guidance it enforces. |
| `disabled` | boolean |  | Whether the check is disabled (set through a check patch); a disabled check is kept. |
| `fixtures` | [CheckFixtures](#checkfixtures) |  | The degradation fixture that proves the check fires, and the passing fixture. |
| `id` | string | yes | Stable rule id, present on every finding the check produces. |
| `parameters` | map |  | Parameters the check takes. |
| `purpose` | string | yes | What the check is for. |
| `severity` | [Severity](#severity) | yes | Default severity of a finding. |
| `weight` | number |  | Weight in measurement. |

## CheckFixtures

The fixtures that prove a check.

| Field | Type | Required | Description |
|---|---|---|---|
| `failing` | string | yes | A fixture that must produce the finding. |
| `passing` | string | yes | A fixture that must not. |

## CheckPatch

A field-level change to a parent's check, by id (see `vocabulary_patches`).

| Field | Type | Required | Description |
|---|---|---|---|
| `disabled` | boolean |  | Disable (`true`) or re-enable (`false`) the check. |
| `id` | string | yes | The parent check to change. |
| `parameters` | map |  | See [`Check::parameters`]; replaces the whole map. |
| `severity` | [Severity](#severity) |  | See [`Check::severity`]. |
| `weight` | number |  | See [`Check::weight`]. |

## ConditionKind

Kinds of condition.

| Value | Meaning |
|---|---|
| `medium` | Print versus digital, and the like. |
| `edition` | An edition or translation. |
| `target` | A vendor rendering target. |

## ConditionToken

One token in the conditions vocabulary.

| Field | Type | Required | Description |
|---|---|---|---|
| `description` | string |  | Plain-language description. |
| `kind` | [ConditionKind](#conditionkind) | yes | What kind of condition it is. |
| `name` | string | yes | The token, matched whole. |

## CssRef

A CSS selector with its rule block, or a reference into the master stylesheet.

| Field | Type | Required | Description |
|---|---|---|---|
| `rule` | string |  | The rule block, when held here rather than in the master stylesheet. |
| `selector` | string | yes | The selector. |

## DeterminationPolicy

How findings become a determination.

| Field | Type | Required | Description |
|---|---|---|---|
| `isbn` | [IsbnPolicy](#isbnpolicy) |  | Whether a submission must name an ISBN: `required` (the default) makes a submission without one `failed` (`det.isbn.missing`); `optional` does not. Either way a named ISBN must be one the package states, if it states any (`det.isbn.mismatch`). |
| `must_review` | list of string |  | Rules whose warnings make a title `conditional` rather than `clean`. Merged under `extends` as a union with the parent's. |
| `must_review_removed` | list of string |  | Rules in the parent's `must_review` that this profile takes out, after the union. Naming a rule the parent's set lacks, or one this profile also adds, is an error. Consumed by resolution: a resolved profile never carries it. |

## Extends

The parent profile: by path (relative to this file) while developing, by content hash once released, or both, in which case the path says where and the hash says what: the resolver loads the path and refuses it if its content address is not the hash. Hashes are written when the profile is released, never by hand.

| Field | Type | Required | Description |
|---|---|---|---|
| `hash` | string |  | The parent's SHA-256 content address (hex), when pinned. |
| `path` | string |  | The parent's path, relative to this file. |

## FileRef

A file the profile names by path and, when pinned, by hash.

| Field | Type | Required | Description |
|---|---|---|---|
| `path` | string | yes | Path in the standard repository. |
| `sha256` | string |  | SHA-256 of the file, hex, when pinned. |

## Grammar

A house's own grammar: the hand-written `house.rnc` that replaces the base grammar's include point (`bps.house.flow`, `bps.house.inline`) with the XHTML elements the house adds. The base names none; its `grammar/house.rnc` is the empty include point.

| Field | Type | Required | Description |
|---|---|---|---|
| `house` | [FileRef](#fileref) |  | The house's `house.rnc`, by path in the standard repository and by hash when pinned: its SHA-256 is recorded beside the path in development, and a released profile names it by hash. |

## Guidance

A public guidance source the metadata policy follows.

| Field | Type | Required | Description |
|---|---|---|---|
| `date` | string | yes | The date the guidance was read (ISO 8601). |
| `source` | string | yes | The source, such as `EPUB Accessibility 1.1` or `DAISY Knowledge Base`. |
| `url` | string |  | The public URL. |
| `version` | string |  | The version or bulletin. |

## Headings

Heading behaviour inside a container.

| Value | Meaning |
|---|---|
| `continue` | Heading levels continue from the surrounding section. |
| `restart` | Heading levels restart inside the container. |

## IsbnPolicy

Whether a submission must name an ISBN.

| Value | Meaning |
|---|---|
| `required` | Every submission names an ISBN-13 (or ISBN-10) with a valid check digit. |
| `optional` | A submission may name none. |

## Kind

What kind of thing a vocabulary entry is, named as editors and typesetters name it, independent of the carrier. Each carrier's style type follows: Word has paragraph, character, table and numbering styles; InDesign has paragraph, character, object, table and cell styles and named lists. A `section` is a container of paragraphs that Word has no element for, so a manuscript marks it: by its opening paragraph's composed style, by a code in its own paragraph whose name is the entry's `name`, or by Word's own section breaks; the converter recognises all three.

| Value | Meaning |
|---|---|
| `paragraph` | A paragraph-level run of text, or a container of one paragraph: a paragraph style in Word and InDesign; a block element. |
| `character` | A span within a paragraph: a character style in Word and InDesign; an inline element. |
| `section` | A container of paragraphs: its `style` is the paragraph style that opens it, and its `name` is its section code. |
| `list` | Numbering or bullets shared by paragraphs: a numbering style in Word; a named list that InDesign paragraph styles refer to; `ol` or `ul`. |
| `table` | A whole table: a table style in Word and InDesign. |
| `cell` | Cells within a table: the conditional parts of a Word table style; a cell style in InDesign; `th` or `td`. |
| `object` | A frame, image or box as an object: no Word style; an object style in InDesign; `figure`, `aside` or `img`. Its `style` is the paragraph style of its caption. |

## LayerRef

A layer to apply: a profile fragment by path (relative to this file), by content hash, or both (the path says where, the hash says what), as [`Extends`].

| Field | Type | Required | Description |
|---|---|---|---|
| `hash` | string |  | The layer's SHA-256 content address (hex), when pinned. |
| `name` | string | yes | A short name for the layer in this profile, such as `gca`. |
| `path` | string |  | The layer's path, relative to this file, when developing. |

## ListMembership

Generated lists an entry may belong to.

| Value | Meaning |
|---|---|
| `loi` | List of illustrations. |
| `lot` | List of tables. |
| `none` | No generated list. |

## Macro

A macro a Word template carries.

| Field | Type | Required | Description |
|---|---|---|---|
| `description` | string | yes | What it does, for the editorial guide. |
| `mac` | string |  | The Mac keys. |
| `name` | string | yes | The macro's name in the template. |
| `windows` | string |  | Its shortcut, if any, as [`Shortcut`] has them. |

## Meaning

The semantic attributes an entry carries: the values processors write on the element and the audit expects to find there. Each is drawn from a published vocabulary.

| Field | Type | Required | Description |
|---|---|---|---|
| `epub_type` | string |  | The `epub:type` value (EPUB 3 Structural Semantics Vocabulary), if any. |
| `role` | string |  | The ARIA or DPUB-ARIA `role`, if any. |

## MetadataPatch

A field-level change to a parent's metadata rule, in `required` or `prohibited`, by id.

| Field | Type | Required | Description |
|---|---|---|---|
| `attributes` | map of string |  | See [`MetadataRule::attributes`]; replaces the whole map. |
| `citation` | string |  | See [`MetadataRule::citation`]. |
| `disabled` | boolean |  | Disable (`true`) or re-enable (`false`) the rule. |
| `element` | string |  | See [`MetadataRule::element`]. |
| `id` | string | yes | The parent rule to change. |
| `reason` | string |  | See [`MetadataRule::reason`]. |
| `severity` | [Severity](#severity) |  | See [`MetadataRule::severity`]. |
| `since` | string |  | See [`MetadataRule::since`]. |
| `text` | string |  | See [`MetadataRule::text`]. |
| `tool_conditions` | list of string |  | See [`MetadataRule::tool_conditions`]; replaces the whole list. |

## MetadataPolicy

The package metadata policy: required and prohibited entries, each cited.

| Field | Type | Required | Description |
|---|---|---|---|
| `guidance` | list of [Guidance](#guidance) |  | Which public guidance this policy follows, with versions and dates. |
| `prohibited` | list of [MetadataRule](#metadatarule) |  | Entries that must be absent. |
| `required` | list of [MetadataRule](#metadatarule) |  | Entries that must be present. |

## MetadataRule

One metadata rule: an element with attribute predicates and an optional text pattern.

| Field | Type | Required | Description |
|---|---|---|---|
| `attributes` | map of string |  | Attributes the element must carry, each value a regular expression matched in full (a literal such as `property: schema:accessMode` is its own regex). |
| `citation` | string | yes | The public specification or guidance this rule cites. |
| `disabled` | boolean |  | Whether the rule is disabled (set through a metadata patch); a disabled rule is kept. |
| `element` | string | yes | The element, with prefix, such as `dc:language` or `meta`. |
| `id` | string | yes | Stable id, the key for `extends` overrides. |
| `reason` | string |  | Why the rule exists, in a sentence: what it guards against, or why a prohibition or a tool condition is there. |
| `severity` | [Severity](#severity) |  | The severity of a finding: `failure` when not set. A specification's SHOULD is a `warning`. |
| `since` | string |  | The guidance version and date this rule was taken from. |
| `text` | string |  | A regular expression the element's text must match in full. |
| `tool_conditions` | list of string |  | Tool versions this rule is conditional on, such as `epubcheck >=5.0`. |

## OverridePolicy

Who may override a finding, whether overrides expire, and what vendors see.

| Field | Type | Required | Description |
|---|---|---|---|
| `expires_after_days` | integer |  | Days after which an override expires; none means no expiry. |
| `roles` | list of string |  | Roles that may record an override. |
| `vendor_visibility` | [VendorVisibility](#vendorvisibility) |  | What a vendor sees of an override. |

## Severity

The one severity vocabulary for every finding. `error` is not a severity: it is the outcome of a tool that did not run.

| Value | Meaning |
|---|---|
| `notice` | Informational; never affects the determination. |
| `warning` | Must be reviewed where the house says so; makes a title `conditional`. |
| `failure` | Blocking; makes a title `failed`. |

## Shortcut

A keyboard shortcut for a style, in a Word template. Keys are modifiers then one key, joined by `+`: the modifiers `Ctrl`, `Alt` and `Shift`, and on a Mac `Opt` (or `Option`) and `Cmd` (or `Command`); the key a letter, a digit or `F1` to `F24`. Each needs `Ctrl`, `Alt` or `Cmd`.

| Field | Type | Required | Description |
|---|---|---|---|
| `mac` | string |  | The keys on a Mac, such as `Cmd+Option+Shift+1`. |
| `style` | string | yes | The style the shortcut applies, by its generated name (`Text First`): a paragraph or character style of the template's manifest. |
| `windows` | string |  | The keys on Windows, such as `Ctrl+Alt+Shift+1`. |

## Structure

Structural constraints on an entry.

| Field | Type | Required | Description |
|---|---|---|---|
| `allowed_children` | list of string |  | The only entries that may appear directly inside (the section head and a figure's caption aside), stated in the grammar itself as the entry's own content model; not with `forbidden_children`, and a superset of `required_children`. |
| `forbidden_children` | list of string |  | Entries that must not appear inside. |
| `heading_level` | integer |  | Heading level, where the element is a heading: outline depth, not visual class. |
| `headings` | [Headings](#headings) |  | For a container of paragraphs such as boxed matter: whether heading levels inside it continue from the surrounding section (the DAISY Knowledge Base's recommendation and the default) or restart. |
| `labelled` | boolean |  | Whether the entry must carry a label (`aria-label` or `aria-labelledby`). |
| `list_membership` | [ListMembership](#listmembership) |  | Membership of a generated list. |
| `outline_level` | integer |  | The outline level of a section's opening style in a manuscript (1 for a chapter title, 2 for the first interior head): what Word's navigation pane shows, what a template sets on the style, and what the converter reads back as depth when nothing else marks the section. When not set: `heading_level`, else 1 for a section with no parents, else one more than its first parent's. |
| `parents` | list of string |  | Allowed parent entries (by name); empty means unconstrained here. |
| `required_children` | list of string |  | Entries that must appear inside. |
| `table_kind` | [TableKind](#tablekind) |  | Table kind, where the element is a table. |

## StyleName

A style name held as three parts: feature, role and modifier.

| Field | Type | Required | Description |
|---|---|---|---|
| `feature` | string |  | The feature (apparatus) the style belongs to, such as `Case Study`; empty for body text. |
| `modifier` | string |  | A modifier, such as `First` or `Continued`. |
| `role` | string | yes | The role within the feature, such as `Title` or `Body`. |

## StylesheetRef

A stylesheet reference with its identity hash and the version comment inside the file. Hashes are written by tooling when the stylesheet is built and when the profile is released, never by hand; a profile in development references by path alone.

| Field | Type | Required | Description |
|---|---|---|---|
| `path` | string | yes | Path in the standard repository or the house's assets. |
| `sha256` | string |  | SHA-256 of the file, hex, when pinned at release. |
| `version` | string |  | The version comment inside the file. |

## Stylesheets

The stylesheets a house uses, each identified by hash.

| Field | Type | Required | Description |
|---|---|---|---|
| `fonts` | [StylesheetRef](#stylesheetref) |  | The `@font-face` declarations, separate from the house stylesheet so a house may drop the base's fonts and use its own. |
| `house` | [StylesheetRef](#stylesheetref) |  | The house stylesheet (the base, overridden by the house). |
| `vendor` | [StylesheetRef](#stylesheetref) |  | One additional vendor stylesheet the house allows. |

## TableKind

Table kinds.

| Value | Meaning |
|---|---|
| `data` | A data table with headers. |
| `layout` | A layout table, which the audit flags. |

## TargetRef

A vendor rendering target the house produces.

| Field | Type | Required | Description |
|---|---|---|---|
| `name` | string | yes | Target name, such as `kindle`. |
| `path` | string | yes | Path of the target's rule file in the standard repository. |
| `version` | string |  | The target rule file's version. |

## TemplateManifest

A template file and the style names it must define.

| Field | Type | Required | Description |
|---|---|---|---|
| `extra_styles` | list of string |  | Style names the template must define beyond those generated from the vocabulary. |
| `macros` | list of [Macro](#macro) |  | Macros the template carries (a macro-enabled template), each named with what it does; the VBA itself is in the template file, maintained by hand. |
| `path` | string | yes | Path to the template file. |
| `sha256` | string |  | SHA-256 of the file, hex, when pinned. |
| `shortcuts` | list of [Shortcut](#shortcut) |  | Keyboard shortcuts for styles, each with its Windows and Mac keys, since the two differ and are written into separate templates. |

## Templates

The Word and InDesign template manifests.

| Field | Type | Required | Description |
|---|---|---|---|
| `indesign` | [TemplateManifest](#templatemanifest) |  | The InDesign template. |
| `word` | [TemplateManifest](#templatemanifest) |  | The Word template. |

## ToolSeverityMapping

A tool's native severity mapped to the one vocabulary.

| Field | Type | Required | Description |
|---|---|---|---|
| `from` | string | yes | The tool's own severity or impact word, such as `ERROR` or `serious`. |
| `to` | [Severity](#severity) | yes | The severity in the one vocabulary. |
| `tool` | string | yes | The tool, such as `epubcheck` or `ace`. |

## VendorVisibility

What a vendor sees of an override.

| Value | Meaning |
|---|---|
| `exists` | The vendor sees that an override exists, not its rationale. |
| `none` | The vendor sees nothing (the default). |
| `full` | The vendor sees the override and its rationale. |

## VocabularyEntry

One meaning in the vocabulary: the element and class that carry it, and how each tool spells it.

| Field | Type | Required | Description |
|---|---|---|---|
| `asserts` | list of [Assertion](#assertion) |  | Assertions over this entry, each a Schematron rule with the entry's element and class as its context (no `context` of their own). |
| `class` | string |  | The class, if the meaning needs one beyond the element. |
| `css` | [CssRef](#cssref) |  | The CSS selector and rule block, or a reference into the master stylesheet. |
| `description` | string |  | Plain-language description of the entry. |
| `disabled` | boolean |  | Whether the entry is disabled (set by a parent's child through a patch); a disabled entry is kept, never deleted. |
| `element` | string | yes | The XHTML element. |
| `kind` | [Kind](#kind) | yes | What kind of thing the entry is; each carrier's style type and the Word marking follow from it. |
| `meaning` | [Meaning](#meaning) |  | The semantic attributes processors add to the element. |
| `name` | string | yes | Stable name, the key for `extends` overrides (such as `chapter`, `case-study`, `note-ref`). |
| `severity` | [Severity](#severity) |  | How the audit treats a violation of this entry. |
| `structure` | [Structure](#structure) |  | Structural constraints the audit checks and the grammar generator reads. |
| `style` | [StyleName](#stylename) |  | The style name as three parts; each carrier's spelling is generated from them. |
| `weight` | number |  | Weight in measurement. |

## VocabularyPatch

A field-level change to a parent's vocabulary entry: every field optional, `name` the key. A field given replaces the parent's; `structure` replaces whole; `asserts` merge by id.

| Field | Type | Required | Description |
|---|---|---|---|
| `asserts` | list of [Assertion](#assertion) |  | Assertions to add, override or disable, merged by id. |
| `class` | string |  | See [`VocabularyEntry::class`]. |
| `css` | [CssRef](#cssref) |  | See [`VocabularyEntry::css`]. |
| `description` | string |  | See [`VocabularyEntry::description`]. |
| `disabled` | boolean |  | Disable (`true`) or re-enable (`false`) the entry. |
| `element` | string |  | See [`VocabularyEntry::element`]. |
| `kind` | [Kind](#kind) |  | See [`VocabularyEntry::kind`]. |
| `meaning` | [Meaning](#meaning) |  | See [`VocabularyEntry::meaning`]. |
| `name` | string | yes | The parent entry to change. |
| `severity` | [Severity](#severity) |  | See [`VocabularyEntry::severity`]. |
| `structure` | [Structure](#structure) |  | See [`VocabularyEntry::structure`]; replaces the whole block. |
| `style` | [StyleName](#stylename) |  | See [`VocabularyEntry::style`]. |
| `weight` | number |  | See [`VocabularyEntry::weight`]. |
