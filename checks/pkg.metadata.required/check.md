# pkg.metadata.required

Every rule of the profile's metadata policy that requires metadata is met.

## What is examined

The `metadata` element of the package document, against the `required` rules of the resolved profile's `metadata_policy`: each rule's element, its attributes and its text pattern, matched in full. The rules, their citations and their severities are the profile's (`profile-format.md` §4); this check is how the audit reports them. An audit evaluates the policy once and reports each unmet rule under this id.

## Parameters

The metadata policy itself (data in the profile).

## The finding

One finding per required rule no element meets, at the package document's `metadata` element, naming the rule and its citation, with the rule's own severity (a SHOULD of the specification is a warning).

## Citation

EPUB 3.3 §5.5 (metadata); EPUB Accessibility 1.1 §2.2 (discovery metadata); schema.org accessibility properties. Each rule cites its own section.

## Severity

`failure`, weight 3, for the policy's MUSTs; each rule may state its own severity.

## Repair

Add the metadata the rule names, in the form its text pattern asks for; the rule's citation says why. The profile's metadata policy lists every required item and its pattern.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: every `schema:accessMode` is removed from the metadata.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
