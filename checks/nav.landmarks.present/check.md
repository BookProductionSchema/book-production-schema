# nav.landmarks.present

The landmarks nav names where the body begins.

## What is examined

The navigation document's `landmarks` nav and the `epub:type` of its links.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `required` | `[bodymatter]` | the landmark types that must each have a link |

## The finding

One finding at the navigation document when it has no `landmarks` nav; one at the nav for each `required` type no link carries.

## Citation

EPUB 3.3 §7.4.4 (the landmarks nav); DAISY Knowledge Base, navigation/landmarks.

## Severity

`failure`, weight 2: reading systems open the book at `bodymatter`.

## Repair

Add a `nav` with `epub:type="landmarks"` and `hidden` to the navigation document, with one link for each landmark the profile requires (`bodymatter`, where the reading begins, always), each link carrying that `epub:type`.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the landmarks nav loses its `bodymatter` link.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
