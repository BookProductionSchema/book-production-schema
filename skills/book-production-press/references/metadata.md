<!-- Generated from book-production-press 0.2.0 and the standard's profile; regenerate, do not edit. -->

# The package metadata of book-production-press 0.2.0

What the control file's `metadata` must state (required) and must not (prohibited). **Element** is the element, with the attributes it must carry; **Text** is a regular expression its text must match in full, when the profile constrains it; a required item's absence is a finding of the given severity. The audit checks these (`pkg.metadata.required`); `validate.sh` does not.

## Required

| Rule | Element | Text | Severity | Why | Citation |
|---|---|---|---|---|---|
| `identifier` | `<dc:identifier>` |  | failure | Every publication is identified; the package's unique-identifier names one (pkg.metadata.identifier). | EPUB 3.3 §5.5.3.1.1 (the dc:identifier element) |
| `title` | `<dc:title>` |  | failure |  | EPUB 3.3 §5.5.3.1.2 (the dc:title element) |
| `language` | `<dc:language>` | `[A-Za-z]{2,3}(-[A-Za-z0-9]{1,8})*` | failure | The language of the content, as a well-formed BCP 47 tag. | EPUB 3.3 §5.5.3.1.3 (the dc:language element); BCP 47 |
| `modified` | `<meta property="dcterms:modified">` | `[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z` | failure | The last modification date, in the form CCYY-MM-DDThh:mm:ssZ the specification fixes. | EPUB 3.3 §5.5.5 (last modified date) |
| `access-mode` | `<meta property="schema:accessMode">` | `auditory\|chartOnVisual\|chemOnVisual\|colorDependent\|diagramOnTactile\|diagramOnVisual\|mathOnAuditory\|mathOnVisual\|musicOnVisual\|tactile\|textOnVisual\|textual\|visual` | failure | The senses the content needs, from the schema.org vocabulary of access modes. | EPUB Accessibility 1.1 §2.2 (package metadata); schema.org accessMode |
| `accessibility-feature` | `<meta property="schema:accessibilityFeature">` |  | failure |  | EPUB Accessibility 1.1 §2.2 (package metadata); schema.org accessibilityFeature |
| `accessibility-hazard` | `<meta property="schema:accessibilityHazard">` | `none` | failure |  | EPUB Accessibility 1.1 §2.2; schema.org accessibilityHazard; Book Production Press style guide (README.md, Metadata) |
| `accessibility-summary` | `<meta property="schema:accessibilitySummary">` | `This publication meets EPUB Accessibility 1\.1 and WCAG 2\.2 Level AA\. It has a table of contents, a page list, structured headings and landmarks; every image has alternative text, and the complex ones a long description; every recording has a transcript and every video captions\. It contains no hazards\.` | warning | A plain-language summary that complements the other metadata and names known deficiencies. | EPUB Accessibility 1.1 §2.2; schema.org accessibilitySummary; Book Production Press style guide (README.md, Metadata) |
| `access-mode-sufficient` | `<meta property="schema:accessModeSufficient">` |  | warning |  | EPUB Accessibility 1.1 §2.2 (package metadata), a SHOULD; schema.org accessModeSufficient |
| `conforms-to` | `<meta property="dcterms:conformsTo">` | `EPUB Accessibility 1\.[1-9][0-9]* - WCAG [2-9]\.[0-9]+ Level (A\|AA\|AAA)` | warning | A conformance claim in exactly the form the specification gives; the base asks for one and warns without it, since a claim is the publisher's to make. | EPUB Accessibility 1.1 §3.5.2 (publication conformance) |
| `publisher` | `<dc:publisher>` | `Book Production Press` | failure | Every book the house publishes names the house as its publisher, exactly. | EPUB 3.3 §5.5.3.2 (the dc:publisher element); Book Production Press style guide (README.md, Metadata) |
| `rights` | `<dc:rights>` | `(?s).*Apache License, Version 2\.0.*` | failure | The house's books are the standard's own documentation, under the Apache License 2.0 with the rest of it. | EPUB 3.3 §5.5.3.2 (the dc:rights element); Book Production Press style guide (README.md, Metadata) |

## Prohibited

| Rule | Element | Text | Severity | Why | Citation |
|---|---|---|---|---|---|
