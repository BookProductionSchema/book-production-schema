# docs

| Document | Written | For |
|---|---|---|
| [`profile-format.md`](profile-format.md) | by hand | the narrative reference of the profile format: every field with its reasons, the merge rules, the audit section |
| [`profile-fields.md`](profile-fields.md) | generated | the field-by-field reference, from the profile's JSON Schema (`profiles/profile.schema.json`) |
| [`package.md`](package.md) | by hand | the package: the control file, includes, the package hash |
| [`vocabulary-principles.md`](vocabulary-principles.md) | by hand | the principles of the base vocabulary: style names, why entries are shaped as they are, what the base prohibits, cross-references |
| [`extensions.md`](extensions.md) | by hand | the `bps:` production extensions: each one's purpose, its renderings in EPUB and InDesign, its carrier in ICML, and the rules for all of them |
| [`word-style-hierarchy.md`](word-style-hierarchy.md) | by hand | the design of which Word paragraph style is based on which, agreed on 2 December 2026 and not yet in the profile: the rules, the tree, what changes from 0.4.0, and what was decided for the standard with it |
| [`schema/`](schema/README.md) | generated | one page per vocabulary entry: selector and attributes, style names, section code, structure, levels, rules, content model |
| [`vocabulary-reference.md`](vocabulary-reference.md) | generated | the plain-language reference of the vocabulary, for vendors, editors and the course |
| [`conversion-spec.md`](conversion-spec.md) | generated | what a converter must produce for each Word style and section code |
| [`editorial-guide.md`](editorial-guide.md) | generated skeleton | which style for what, Word's own features, what not to type; completed by a working editor |

The documents marked generated are generated from the profile; each names in its first line the profile it is generated from, and the next release regenerates it. They are the standard's documents, complete as they stand, and a fork may maintain them by any means, by hand included. The narrative documents are checked by hand against the generated ones at each base release.
