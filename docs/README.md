# docs

| Document | Written | For |
|---|---|---|
| [`profile-format.md`](profile-format.md) | by hand | the narrative reference of the profile format: every field with its reasons, the merge rules, the audit section |
| [`profile-fields.md`](profile-fields.md) | generated | the field-by-field reference, from the types |
| [`package.md`](package.md) | by hand | the package: the control file, includes, the package hash |
| [`schema/`](schema/README.md) | generated | one page per vocabulary entry: meaning, style names, section code, structure, rules, CSS, content model |
| [`vocabulary-reference.md`](vocabulary-reference.md) | generated | the plain-language reference of the vocabulary, for vendors, editors and the course |
| [`conversion-spec.md`](conversion-spec.md) | generated | what a converter must produce for each Word style and section code |
| [`editorial-guide.md`](editorial-guide.md) | generated skeleton | which style for what, Word's own features, what not to type; completed by a working editor in M3 |

The documents marked generated are produced from the profile by Kruxia's tooling and committed; that is a convenience of the maintainers, not a property of the standard (D44): they are the standard's documents, complete as they stand, and a fork may maintain them by hand. The narrative documents are checked by hand against the generated ones at each base release.
