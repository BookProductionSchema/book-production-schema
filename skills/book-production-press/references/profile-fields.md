<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# The profile format: field reference

Every field of a profile document, as the profile's JSON Schema, [`profiles/profile.schema.json`] (`../profiles/profile.schema.json` in the standard), states it. The narrative reference, with the reasons and the merge rules, is [`profile-format.md`](profile-format.md).

## Profile

A house profile as authored (before `extends` resolution).

| Field | Type | Required | Description |
|---|---|---|---|
| `assertions` | list of [Assertion](#assertion) |  | Assertions that belong to no one entry, each with its own `context`. |
| `audit` | [Audit](#audit) |  | The audit section: the checks implemented in code and how findings are judged. |
| `check_patches` | list of [CheckPatch](#checkpatch) |  | Field-level changes to the parent's checks, by id. Empty after resolution. |
| `conditions` | list of [ConditionToken](#conditiontoken) |  | The conditions vocabulary: whole tokens, never substrings. |
| `description` | string |  | Plain-language description. |
| `extends` | [Extends](#extends) |  | The parent profile, if any. |
| `generated` | [Generated](#generated) |  | What generated matter is made of that is the house's to say: the words of generated labels, the contents' shape and the index's style. |
| `grammar` | [Grammar](#grammar) |  | The house's own grammar: its `house.rnc`, which replaces the base's include point. |
| `layers` | list of [LayerRef](#layerref) |  | Layers applied in order between the parent and this profile's own sections: a certifier's rules, or any shared fragment, each a profile file with no `extends` of its own. Empty after resolution. |
| `metadata_patches` | list of [MetadataPatch](#metadatapatch) |  | Field-level changes to the parent's metadata rules, by id. Empty after resolution. |
| `metadata_policy` | [MetadataPolicy](#metadatapolicy) |  | Required and prohibited package metadata, with citations and certifier guidance. |
| `name` | string | yes | The profile's name, such as `bps-base` or a house's slug. |
| `namespaces` | map of string |  | Namespace prefixes, bound once for the grammar, the vocabulary and the assertions; the base binds `h`, `epub`, `bps`, `math`, `xs` and `xml`, which no profile may rebind. |
| `specimen` | [Specimen](#specimen) |  | How the profile's specimen, its exemplar, is made: the full way, or the plain way of a house whose manuscripts take no section codes. |
| `stylesheets` | [Stylesheets](#stylesheets) |  | The stylesheets the house uses and their identity hashes. |
| `targets` | list of [TargetRef](#targetref) |  | Vendor rendering targets the house produces. |
| `templates` | [Templates](#templates) |  | The Word and InDesign template manifests. |
| `value_sets` | map of [ValueSet](#valueset) |  | Named, cited vocabularies of attribute values (`{ set: language }` in an entry's `xhtml`); a child adds or replaces a set whole, and removes one with `null`. |
| `version` | string | yes | The profile's version string (semantic version for the base). |
| `vocabulary` | list of [VocabularyEntry](#vocabularyentry) |  | The vocabulary: element and class carrying each meaning. |
| `vocabulary_patches` | list of [VocabularyPatch](#vocabularypatch) |  | Field-level changes to the parent's vocabulary entries, by name; explicit, so that a partial entry is never mistaken for a whole one. Empty after resolution. |

## Assertion

One Schematron assertion, carried in the profile so that every rule has its id, severity and citation beside the rest of the house's knowledge. The Schematron carries one rule per assertion; a finding carries the id.

| Field | Type | Required | Description |
|---|---|---|---|
| `citation` | string | yes | The public specification or guidance this assertion enforces, or the house's own style guide for a house assertion. |
| `context` | string |  | The rule context (XPath), required on a profile-level assertion and not allowed on an entry's, whose context is the entry's selector. |
| `disabled` | boolean |  | A child disables a base assertion with `disabled: true`. |
| `id` | string | yes | Stable id, unique across the resolved profile; the key for `extends` overrides. |
| `message` | string | yes | What a reader is told when it does not hold. |
| `parameters` | map |  | The values the test reads as variables (`$name`), so that what a house may tune is data beside the test, never a constant in it: a string, number or boolean, a list of them (an XPath sequence), or a map of them by string key (an XPath map). The Schematron states each as a `let` in the assertion's rule. |
| `severity` | [Severity](#severity) | yes | The severity of a finding. |
| `test` | string | yes | The test (XPath 3.1) that must hold for every node in the context. |

## AttributeValue

What an attribute must hold: a regular expression the whole value matches (a literal matches itself), one of a list of them, a value of a named value set, or any value at all (`true`). On a token-list attribute (`class`, `epub:type`, `role`, `bps:cond`) each form is read per token.

| Form | Meaning |
|---|---|
| boolean | `true`: the attribute is present, with any value. (`false` is refused by the validator.) |
| string | A regular expression the whole value must match; a literal matches itself. |
| list of string | The value matches one of these. |
| { set: string } | The value is in the named value set (`value_sets`, or `conditions`). |

## Audit

The audit section. Everything here is a delta over the parent's, like the rest of the profile; a vendor target carries an audit delta the same way.

| Field | Type | Required | Description |
|---|---|---|---|
| `checks` | list of [Check](#check) |  | The checks implemented in code (EPUBCheck, Ace and the audit's own), tuned here. |
| `determination` | [DeterminationPolicy](#determinationpolicy) |  | How findings become a determination. |
| `override_vocabulary` | list of string |  | The reasons an override may give. Merged under `extends` as a union with the parent's. |
| `override_vocabulary_disabled` | list of string |  | Reasons in the parent's override vocabulary that this profile disables, after the union. Naming a reason the parent's vocabulary lacks, or one this profile also adds, is an error. A resolved profile keeps the disabled reasons listed, as it keeps a disabled entry; a child enables one again by naming it in `override_vocabulary`. |
| `overrides` | [OverridePolicy](#overridepolicy) |  | Who may override a finding, whether overrides expire, and what vendors see; the parent's when not set. |
| `tool_severity_map` | list of [ToolSeverityMapping](#toolseveritymapping) |  | How each tool's native severities map to the one vocabulary. |

## BaseStyle

A base style of the templates: a paragraph style that other paragraph styles are based on, or one stated so that it stands on the carrier's root. Its name is a style's whole name: most often the first style of a group, which the rest of the group follows (`Text`, `Copyright Text`, `Figure Caption`, `Source`, `List 1`), or a role that is no entry's style (`Title`, `Section Title`, `Number`). Where it is the style of an active entry it is that entry's style; where it is no active entry's it is for design only: kept in a template while a style stands on it, hidden from a writer's styles, and no paragraph of a manuscript may be left in it.

| Field | Type | Required | Description |
|---|---|---|---|
| `based_on` | string |  | The base style it is itself based on, by name; absent, the carrier's own root style (`Normal` in Word). |
| `name` | string | yes | The style's name in both carriers. |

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

## ConditionKind

Kinds of condition.

| Form | Meaning |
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

## ContentsShape

The contents' shape: how deep it lists, and which sections are the body, so that what comes before the body is front matter and what comes after it back matter.

| Field | Type | Required | Description |
|---|---|---|---|
| `body` | list of string |  | The `epub:type`s of the sections the body is made of (`part`, `chapter`): the body runs from the first such section to the last. |
| `closing` | list of string |  | The `epub:type`s of the sections that close the body when they follow its last section straight after it (`conclusion`, `epilogue`, `afterword`). |
| `depth` | integer |  | How many levels of sections the contents lists: 1 is the top-level sections alone (a part's chapters are listed under it at any depth); 2 lists each one's sections too. |

## DeterminationPolicy

How findings become a determination.

| Field | Type | Required | Description |
|---|---|---|---|
| `isbn` | [IsbnPolicy](#isbnpolicy) |  | Whether a submission must have an ISBN: the one it names or, when it names none, one its package states in any of its identifiers. `required` (the default) makes a submission with neither `failed` (`det.isbn.missing`); `optional` does not. Either way a named ISBN must be one the package states, if it states any (`det.isbn.mismatch`). |
| `must_review` | list of string |  | Rules whose warnings make a title `conditional` rather than `clean`. Merged under `extends` as a union with the parent's. |
| `must_review_disabled` | list of string |  | Rules in the parent's `must_review` that this profile disables, after the union. Naming a rule the parent's set lacks, or one this profile also adds, is an error. A resolved profile keeps the disabled rules listed, as it keeps a disabled entry; a child enables one again by naming it in `must_review`. |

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

## Generated

What generated matter is made of that is the house's to say (`docs/profile-format.md` §6.1). Every field is optional so that a child changes one and keeps the rest of its parent's: a resolved profile has the base's values wherever no house states its own.

| Field | Type | Required | Description |
|---|---|---|---|
| `contents` | [ContentsShape](#contentsshape) |  | The contents' shape. |
| `index` | [IndexStyle](#indexstyle) |  | The index's style. |
| `words` | [GeneratedWords](#generatedwords) |  | The words a generated label is made of beside the profile's own names. |

## GeneratedWords

The words of generated labels that are not the profile's names of its entries.

| Field | Type | Required | Description |
|---|---|---|---|
| `back` | string |  | The link back from an endnote to its call (`↩`). |
| `back_to_note` | string |  | Before a note's number, in the name of the link back to its call (`Back to note`). |
| `description_of` | string |  | Before the name of what a long description describes (`Description of`). |
| `skip_the` | string |  | Before the name of what a skip link skips (`Skip the`). |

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

## Heading

A section's heading: whether it is required, and the `heading` entries it may be.

| Field | Type | Required | Description |
|---|---|---|---|
| `allowed` | list of string |  | The `heading` entries the heading may be. |
| `required` | boolean |  | Whether the section must open with a heading; `false` admits one without demanding it. A print page marker before the heading is passed over. |

## IndexSort

How an index's entries are ordered.

| Form | Meaning |
|---|---|
| `letter-by-letter` | Spaces and punctuation ignored. |
| `word-by-word` | Spaces significant, punctuation ignored. |

## IndexStyle

An index's style (`docs/profile-format.md` §6.1).

| Field | Type | Required | Description |
|---|---|---|---|
| `ignored` | list of string |  | The words a sub-entry sorts without when it begins with them (`of`, `the`). |
| `letter_heads` | boolean |  | A letter head before each letter's entries, where the profile has an entry for one. |
| `run_in` | boolean |  | Sub-entries run in after their main entry, not a list within it. |
| `sort` | [IndexSort](#indexsort) |  | The order of its entries. |

## IsbnPolicy

Whether a submission must have an ISBN: one it names, or one its package states.

| Form | Meaning |
|---|---|
| `required` | Every submission has an ISBN-13 (or ISBN-10) with a valid check digit: the one it names, or when it names none, one its package states in any of its identifiers. |
| `optional` | A submission may have none. |

## Kind

What kind of thing a vocabulary entry is, named as editors and typesetters name it, independent of the carrier. Each carrier's style type follows from it.

| Form | Meaning |
|---|---|
| `paragraph` | A paragraph-level run of text, or a container of one paragraph: a paragraph style in Word and InDesign; a block element. |
| `character` | A span within a paragraph: a character style in Word and InDesign; an inline element. |
| `heading` | The heading of a section: a paragraph style with an outline level; `h1` to `h6` by depth, so it states no element. |
| `section` | A sectioning container: a part of the book with a place in the outline, which may have a heading and counts toward the depth of the headings inside it; `section`, `aside`, `nav`. No style of its own: opened by its heading's style, a code named by `name`, or a break. |
| `group` | A grouping container: paragraphs held together for what they are, with no heading and no effect on depth; `div`, `blockquote`, `li`. No style of its own. |
| `list` | Numbering or bullets shared by paragraphs: a numbering style in Word; a named list that InDesign paragraph styles refer to; `ol` or `ul`, with a paragraph style per level. |
| `table` | A whole table: a table style in Word and InDesign. |
| `cell` | Cells within a table: the conditional parts of a Word table style; a cell style in InDesign; `th` or `td`. |
| `object` | A frame, image or box as an object: no Word style; an object style in InDesign; `figure`, `img`. Its caption is a `paragraph` entry within it. |

## LayerRef

A layer to apply: a profile fragment by path (relative to this file), by content hash, or both (the path says where, the hash says what), as [`Extends`].

| Field | Type | Required | Description |
|---|---|---|---|
| `hash` | string |  | The layer's SHA-256 content address (hex), when pinned. |
| `name` | string | yes | A short name for the layer in this profile, such as `gca`. |
| `path` | string |  | The layer's path, relative to this file, when developing. |

## Level

One level of a list: its numbering, its number text and its paragraph style.

| Field | Type | Required | Description |
|---|---|---|---|
| `number` | string |  | The numbering, in CSS's `list-style-type` vocabulary (`decimal`, `lower-alpha`, …); absent or `null`, the level is not numbered and its marker is `text`. |
| `style` | [StyleName](#stylename) | yes | The paragraph style of items at this level. |
| `text` | string | yes | The number text, `%1` to `%9` standing for the number at each level (`%1.`, `%1.%2.`), or the bullet character. |

## LevelPatch

A change to one list level: a field given replaces the level's.

| Field | Type | Required | Description |
|---|---|---|---|
| `number` | string |  | See [`Level::number`]; `null` removes it. |
| `style` | [StylePatch](#stylepatch) |  | See [`Level::style`], merged by part. |
| `text` | string |  | See [`Level::text`]. |

## Macro

A macro a Word template carries.

| Field | Type | Required | Description |
|---|---|---|---|
| `description` | string | yes | What it does, for the editorial guide. |
| `mac` | string |  | The Mac keys. |
| `name` | string | yes | The macro's name in the template. |
| `windows` | string |  | Its shortcut, if any, as [`Shortcut`] has them. |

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

| Form | Meaning |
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

## Specimen

How a profile's specimen is made (`docs/profile-format.md` §6.2): the book generated from the resolved profile that uses every active entry, with its Word manuscript. A child's `form` replaces its parent's; a resolved profile that states none has the full form.

| Field | Type | Required | Description |
|---|---|---|---|
| `form` | [SpecimenForm](#specimenform) |  | The form of the specimen: `full` where no profile in the chain states one. |

## SpecimenForm

The form of a profile's specimen.

| Form | Meaning |
|---|---|
| `full` | Every active entry in every arrangement a manuscript may hold it in, with a section code wherever a style alone cannot say where a feature begins and ends, a run-in label naming each style the first time it is used, and parts. What a vendor is handed to prove a converter on. |
| `plain` | A book as an author of the house writes one: every active entry, arranged so that no feature needs a section code (no text returns to a level after a subsection, no feature stands in another, no two features with no heading stand together, nothing is conditional), with no run-in labels and no parts; and its cover is not in its manuscript but beside it. |

## Structure

What is checked of an entry's contents. Every name is an entry name, never an element name.

| Field | Type | Required | Description |
|---|---|---|---|
| `allowed` | list of string |  | The entries that may appear directly inside beside the `required` ones, which are admitted without being listed. Absent, the entry admits what the hand-written grammar admits for its element and kind; given, the required entries and exactly these; empty, the required entries and nothing else. A `section` also takes its heading and, wherever a page begins in it, a print page marker, neither of them listed. |
| `heading` | [Heading](#heading) or `none` |  | On a `section`: whether it has a heading and which `heading` entries it may be; absent (or `none`) admits none. |
| `nav` | string |  | The `nav` entry whose list points at this entry (`loi`, `lot`, `loa`, `lov`). |
| `required` | list of string |  | Entries that must each appear directly inside. |

## StructurePatch

A change to an entry's `structure`: a field given replaces the entry's; `null` removes it.

| Field | Type | Required | Description |
|---|---|---|---|
| `allowed` | list of string |  | See [`Structure::allowed`]. |
| `heading` | [Heading](#heading) or `none` |  | See [`Structure::heading`]; `none` or `null` removes it. |
| `nav` | string |  | See [`Structure::nav`]. |
| `required` | list of string |  | See [`Structure::required`]. |

## StyleName

A style name as parts. On a container (`section`, `group`, `object`) only `feature`: the apparatus name as Word and InDesign spell it, the prefix of every member's style name. On a member: `role` and `modifier`, `outline_level` on a heading (or a paragraph whose style carries one), `word` or `indesign` where one carrier's whole name differs from the composed one, and `based_on` where the based-on rule does not find the base style the style is built on. On a `cell`, and on an `object` beside its `feature`, `indesign` names the entry's InDesign cell style or object style, which Word has none for.

| Field | Type | Required | Description |
|---|---|---|---|
| `based_on` | string |  | On a paragraph's, a heading's or a list level's style: the base style it is based on in the templates, by the name `templates.base_styles` gives it, where it follows another than the based-on rule finds (the base style of the same role and modifier, else of the role, else the default): a style of a group on the group's first style, a title inside a section on that title's base style. |
| `feature` | string |  | On a container: the feature's name as the tools spell it, such as `Case Study`. |
| `indesign` | string |  | The whole InDesign style name, when it is not the composed one. On a `cell` or an `object` entry, which have a style in InDesign alone and no parts to compose its name from, the name of its InDesign cell style or object style. |
| `modifier` | string |  | On a member: a modifier, such as `First` or `Continued`, or a list level's `'2'`. |
| `outline_level` | integer |  | The outline level the Word template sets on the paragraph style, 1 to 9: required on a `heading`, allowed on a `paragraph`. |
| `role` | string |  | On a member: the role within its feature, such as `Title`, `Text` or `Caption`. |
| `word` | string |  | The whole Word style name, when it is not the composed one. |

## StylePatch

A change to a style name: a part given replaces the entry's; a part set to `null` is removed.

| Field | Type | Required | Description |
|---|---|---|---|
| `based_on` | string |  | See [`StyleName::based_on`]. |
| `feature` | string |  | See [`StyleName::feature`]. |
| `indesign` | string |  | See [`StyleName::indesign`]. |
| `modifier` | string |  | See [`StyleName::modifier`]. |
| `outline_level` | integer |  | See [`StyleName::outline_level`]. |
| `role` | string |  | See [`StyleName::role`]. |
| `word` | string |  | See [`StyleName::word`]. |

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

The Word and InDesign template manifests, and the base styles both templates are built on.

| Field | Type | Required | Description |
|---|---|---|---|
| `base_styles` | list of [BaseStyle](#basestyle) |  | The base styles: the paragraph styles a template's other paragraph styles are based on, each stated once with what it is itself based on, and the styles that stand alone on the carrier's root. The hierarchy they make is about appearance: a style sits under the style it most looks like, so that a change to a template's design touches as few styles as it can. A style is based on the base style it states (`based_on`), else on the one named by its role and modifier where there is one, else on the one named by its role, else on `default_base_style`. |
| `default_base_style` | string |  | The base style a paragraph style is based on when no base style has its role's name and it states none: the running text's. Absent, such a style is based on the carrier's own root style (`Normal` in Word). |
| `indesign` | [TemplateManifest](#templatemanifest) |  | The InDesign template. |
| `word` | [TemplateManifest](#templatemanifest) |  | The Word template. |

## ToolSeverityMapping

A tool's native severity mapped to the one vocabulary.

| Field | Type | Required | Description |
|---|---|---|---|
| `from` | string | yes | The tool's own severity or impact word, such as `ERROR` or `serious`. |
| `to` | [Severity](#severity) | yes | The severity in the one vocabulary. |
| `tool` | string | yes | The tool, such as `epubcheck` or `ace`. |

## ValueSet

A named, cited vocabulary of attribute values: closed (`values`) or open (`pattern`).

| Field | Type | Required | Description |
|---|---|---|---|
| `citation` | string | yes | The public vocabulary the set comes from. |
| `pattern` | string |  | A regular expression the whole value must match, when the vocabulary is open. |
| `values` | list of string |  | The values, when the vocabulary is closed. |

## VendorVisibility

What a vendor sees of an override.

| Form | Meaning |
|---|---|
| `exists` | The vendor sees that an override exists, not its rationale. |
| `none` | The vendor sees nothing (the default). |
| `full` | The vendor sees the override and its rationale. |

## VocabularyEntry

One entry of the vocabulary: one type of content element, with what is needed to carry it through every stage: its element and attributes in the canonical XHTML (`xhtml`), its style name parts in Word and InDesign (`style`), the container it occurs inside (`within`), and what is checked of its contents (`structure`).

| Field | Type | Required | Description |
|---|---|---|---|
| `assertions` | list of [Assertion](#assertion) |  | Assertions over this entry, each a Schematron rule with the entry's selector as its context (no `context` of their own). |
| `description` | string |  | Plain-language description of the entry. |
| `disabled` | boolean |  | Whether the entry is disabled (set by a child through a patch); a disabled entry is kept, never deleted. |
| `kind` | [Kind](#kind) | yes | What kind of thing the entry is; each carrier's style type and the Word marking follow from it. |
| `levels` | map of [Level](#level) |  | A list's levels, keyed by level number (1 the outermost, 9 at most), each with its numbering and paragraph style. |
| `name` | string | yes | Stable name, the key for `extends` overrides and the section code of a section. |
| `severity` | [Severity](#severity) |  | The severity of the findings of the rules that follow from `xhtml` and `structure`; `failure` when not set. |
| `structure` | [Structure](#structure) |  | What is checked of the entry's contents. |
| `style` | [StyleName](#stylename) |  | The style name parts: `feature` on a container; `role`, `modifier` and the carrier overrides on a member; `outline_level` on a heading. |
| `within` | string |  | The container entry (a `section`, `group` or `object`) this entry occurs inside, by name: the selector's ancestor, and the entry whose `style.feature` prefixes this entry's style name. An entry with no `within` occurs anywhere and is the fallback for its element and class. |
| `xhtml` | [Xhtml](#xhtml) |  | The element and the attributes it carries in the canonical XHTML. |

## VocabularyPatch

A field-level change to a parent's vocabulary entry: every field optional, `name` the key. `xhtml`, `style` and `structure` merge by field and an attribute or field set to `null` is removed; `levels` merge by level number, field by field, and a level set to `null` is removed; `assertions` merge by id.

| Field | Type | Required | Description |
|---|---|---|---|
| `assertions` | list of [Assertion](#assertion) |  | Assertions to add, override or disable, merged by id. |
| `description` | string |  | See [`VocabularyEntry::description`]. |
| `disabled` | boolean |  | Disable (`true`) or re-enable (`false`) the entry. |
| `kind` | [Kind](#kind) |  | See [`VocabularyEntry::kind`]. |
| `levels` | map of [LevelPatch](#levelpatch) |  | See [`VocabularyEntry::levels`]; merged by level number, a level set to `null` removed. |
| `name` | string | yes | The parent entry to change. |
| `severity` | [Severity](#severity) |  | See [`VocabularyEntry::severity`]. |
| `structure` | [StructurePatch](#structurepatch) |  | See [`VocabularyEntry::structure`]; merged by field, a field set to `null` removed. |
| `style` | [StylePatch](#stylepatch) |  | See [`VocabularyEntry::style`]; merged by field, a part set to `null` removed. |
| `within` | string |  | See [`VocabularyEntry::within`]; `null` removes it. |
| `xhtml` | [XhtmlPatch](#xhtmlpatch) |  | See [`VocabularyEntry::xhtml`]; merged by field, an attribute set to `null` removed. |

## Xhtml

The XHTML form of an entry: the element, whether it must be labelled, and the attributes it carries, each a requirement spelled as the attribute is written (`class`, `epub:type`, `role`, `scope`, `lang`), each the source of one generated rule.

| Field | Type | Required | Description |
|---|---|---|---|
| `element` | string |  | The element in the canonical XHTML, with its prefix when not XHTML (`math:math`, `bps:comment`); absent on a `heading` entry, whose element is its depth. |
| `labelled` | boolean |  | Whether the element carries `aria-label` or `aria-labelledby` naming an id inside it. |
| *any other key* | [AttributeValue](#attributevalue) |  | A further field, keyed by its own name. |

## XhtmlPatch

A change to an entry's `xhtml`: fields given replace the entry's; an attribute set to `null` is removed.

| Field | Type | Required | Description |
|---|---|---|---|
| `element` | string |  | See [`Xhtml::element`]. |
| `labelled` | boolean |  | See [`Xhtml::labelled`]. |
| *any other key* | [AttributeValue](#attributevalue) |  | A further field, keyed by its own name. |
