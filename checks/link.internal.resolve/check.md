# link.internal.resolve

Every link within the publication reaches its target.

## What is examined

Every `a` with an `href` in the documents of the reading order (the spine without the navigation document, whose links are `nav.toc.targets`'s), other than an `href` with a scheme (`https:`, `mailto:`), which leaves the publication. The `href` is percent-decoded and resolved against its document: the file it names must be in the container, and its fragment, when the file is a content document, must be an id of it. A link that names its own file (`chapter.xhtml#s1` inside `chapter.xhtml`) is examined as well: within a file a link is the fragment alone.

## Parameters

None.

## The finding

One finding at each link: whose file the container lacks, naming the file; whose fragment is not an id of its file, naming the file; or that names its own file.

## Citation

EPUB 3.3 §6.1 (XHTML content documents): a link's target is a resource of the publication. WCAG 2.2 SC 2.4.4 (link purpose): a link that goes nowhere has no purpose a reader can follow. A link to its own file by name makes some reading systems reload the document, losing the reader's place.

## Severity

`failure`, weight 2: a reader who follows the link reaches nothing.

## Repair

Point the link at an id the target document has, adding the id to the element the link means, or remove the link. Within one file, write the fragment alone (`#s1`).

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the last section of the last document of the reading order gains a paragraph linking to `#no-such-target`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
