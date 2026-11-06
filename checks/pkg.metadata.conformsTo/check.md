# pkg.metadata.conformsTo

Each EPUB Accessibility conformance claim is one the specification defines.

## What is examined

Every `dcterms:conformsTo` of the package document that is not a refinement, with its whitespace normalised. A value that begins `EPUB Accessibility`, or an IDPF EPUB Accessibility 1.0 URL, is a conformance claim; any other value (another standard's identifier, or `none`) is not this check's. And every `a11y:certifierCredential` and `a11y:certifierReport`.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `versions` | `["1.1"]` | the EPUB Accessibility versions a claim may name |
| `wcag` | `["2.0", "2.1", "2.2"]` | the WCAG versions a claim may name |
| `allowed` | `[]` | the exact claims the profile accepts; empty accepts every defined one |
| `require_certifier` | `false` | whether a claim needs an `a11y:certifiedBy` |

When a new WCAG or EPUB Accessibility version is published, a profile adds it to `wcag` or `versions`; the specification says its list of strings grows with them.

## The finding

- One finding at each claim that is not `EPUB Accessibility <version> - WCAG <version> Level <level>` with a version of `versions`, a version of `wcag` and a level `A`, `AA` or `AAA` (for example `WCAG 2.3`, which does not exist, or a missing `Level`).
- One finding at each claim in the EPUB Accessibility 1.0 URL form (`http://www.idpf.org/epub/a11y/accessibility-20170105.html#wcag-aa`), which EPUB Accessibility 1.1 replaced with strings.
- One finding at each claim not in `allowed`, when `allowed` lists any.
- One finding at each certifier credential or report that refines no `a11y:certifiedBy` (and is not beside an unrefined one).
- With `require_certifier`, one finding at the metadata when a claim is made and no `a11y:certifiedBy` names the evaluator.

The form a claim must take, and whether one is required, is the metadata policy's `conforms-to` rule (`pkg.metadata.required`); this check adds what a regular expression cannot state: the vocabulary of versions and levels.

## Citation

EPUB Accessibility 1.1 §3.5.2 (publication conformance: the string `EPUB Accessibility A11Y-VER - WCAG WCAG-VER Level WCAG-LVL`, matched exactly after whitespace normalisation, with the strings defined at publication for WCAG 2.0, 2.1 and 2.2), §3.5.3 (evaluator information: `a11y:certifiedBy`, `a11y:certifierCredential`, `a11y:certifierReport`), Appendix C (the 1.0 URLs replaced with strings). Read 3 November 2026.

§3.5.3.1 makes `a11y:certifiedBy` a MUST of a conformance claim. The base is certifier-neutral and a house may state its evaluation in the audit's record instead, so the base leaves `require_certifier` off; a house or a certifier's layer that follows the specification to the letter sets it.

## Severity

`failure`, weight 2: a claim in a string no reading system or retailer recognises is no claim at all, and a claim that names a version that does not exist is a false one.

## Repair

Write the claim exactly as the specification gives it, for example `EPUB Accessibility 1.1 - WCAG 2.2 Level AA`, naming the WCAG version and level the publication was evaluated against; replace a 1.0 URL with the 1.1 string for the same level. A credential or report refines the `a11y:certifiedBy` it belongs to (`refines="#certifier"`).

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the claim names WCAG 2.3, a version that does not exist (the policy's regular expression accepts it).
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
