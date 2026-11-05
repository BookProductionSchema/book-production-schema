<!-- Generated from book-production-press 0.2.0 and the standard's check catalogue's Repair sections; regenerate, do not edit. -->

# Repairing the findings of book-production-press 0.2.0

For each check, what its finding means and how it is repaired, from the check catalogue. Fix the cause, not the symptom: one cause often makes several findings, across checks and tools. A grammar or Schematron finding names its rule and the element; look the element up in [the vocabulary](vocabulary.md) and give it the class, attributes and place the entry asks for.

## `pkg.metadata.required`

Every rule of the metadata policy's required list is met (failure).

Add the metadata the rule names, in the form its text pattern asks for; the rule's citation says why. The profile's metadata policy lists every required item and its pattern.

## `pkg.metadata.identifier`

package/@unique-identifier names a dc:identifier; an ISBN identifier is a urn:isbn: value or refined by identifier-type (failure).

Make the package's `unique-identifier` the id of a `dc:identifier`, and write an ISBN identifier as `urn:isbn:9780000000019` (or refine it with `identifier-type`).

## `pkg.metadata.modified`

One dcterms:modified, naming a real date and time (its presence and form are the metadata policy's) (failure).

State exactly one `meta property="dcterms:modified"`, a real date and time in UTC in the form `2026-11-03T14:05:00Z`, updated whenever the package changes.

## `pkg.metadata.language`

The package carries a well-formed xml:lang; every dc:language is a well-formed BCP 47 tag, and one the profile allows when it lists them (failure).

Give the `package` element an `xml:lang`, and every `dc:language` a well-formed BCP 47 tag (`en`, `en-GB`, `fr-CA`), one of those the profile allows when it lists them.

## `pkg.metadata.date`

One dc:date, a W3C-DTF date (warning).

State exactly one `dc:date`, the publication date, in W3C-DTF form: `2026`, `2026-11` or `2026-11-03`.

## `pkg.metadata.meta-property`

An unprefixed meta property is reserved by EPUB 3.3; a prefixed one uses a reserved or declared prefix (failure).

Use only properties EPUB 3.3 reserves, or prefixed properties whose prefix the package declares (`schema:`, `dcterms:`, `a11y:` are reserved already). Drop or prefix a made-up property.

## `pkg.metadata.claims-vs-findings`

The accessibility features claimed are borne out by the content: page break markers, MathML, an index, text alternatives (failure).

Make the claim and the content agree: either fix the content (add the alternative text, the page breaks, the index the metadata promises) or remove the claim it does not bear out. Never keep a claim the book does not meet.

## `pkg.pagelist-source`

A page list exactly when the package declares the source of its pagination (failure).

When the book has a page list, say where its pages come from (`dc:source` with a `source-of` refinement of `pagination`, naming the print edition); when it has none, remove the declared source.

## `pkg.spine.cover-first`

The cover's document is the first spine item, outside the linear order when it holds only the cover (warning).

Make the cover's document the first `itemref` of the spine, and mark it `linear="no"` when it holds the cover and nothing else.

## `pkg.metadata.conformsTo`

Each EPUB Accessibility conformance claim is a string the specification defines; a certifier's credential or report refines the a11y:certifiedBy it names (failure).

Write the claim exactly as the specification gives it, for example `EPUB Accessibility 1.1 - WCAG 2.2 Level AA`, naming the WCAG version and level the publication was evaluated against; replace a 1.0 URL with the 1.1 string for the same level. A credential or report refines the `a11y:certifiedBy` it belongs to (`refines="#certifier"`).

## `pkg.metadata.summary`

The accessibility summary is plain text, within the length limit, in the form the profile gives (warning).

Write the summary as one or two plain sentences, under `max_length` characters, that say what the other accessibility metadata cannot: the features beyond the conformance claim and any known shortcoming. Do not repeat the conformance claim. Under a house that gives its summary sentence, use exactly that sentence.

## `pkg.guide.consistent`

A legacy guide or NCX, when a rendering carries one, agrees with the navigation document (notice).

Regenerate the guide and the NCX from the navigation document, or remove them: an EPUB 3 publication does not need them.

## `pkg.manifest.fonts`

Every font has a core font media type its bytes agree with, and a stylesheet refers to it (warning).

Give the font the core media type of its format (for a `.woff2` file, `font/woff2`). If its bytes are not that format, the file is misnamed or damaged: replace it with the font itself. Remove a font no stylesheet uses, or add the `@font-face` rule that uses it.

## `cover.manifest`

One manifest item carries cover-image; it is an image the container holds (failure).

Declare exactly one manifest item with `properties="cover-image"`, pointing at an image file that is in the container with an image media type. Remove the property from any other item.

## `cover.document`

A spine document shows the cover image with epub:type cover and role doc-cover, alone in its section (failure).

Put the cover image in its own spine document (or its own first section), in `section.cover > p.cover-image > img`, and give the `img` both `epub:type="cover"` and `role="doc-cover"`. Move any other image out of that section.

## `cover.alt`

The cover image's text alternative names the title and the creators (failure).

Give the cover image an `alt` that names the book: its title, and what the profile's `names` asks for (the author, most often), in the reader's words, not a file name. "Cover of *A Small Book of Bridges* by Ada Example" is enough; describe the artwork only where it carries meaning the title does not.

## `cover.format`

The cover image is JPEG or PNG, in RGB or greyscale (warning).

Re-export the cover as a JPEG or PNG (whatever the profile's `formats` names) in RGB or greyscale. A CMYK cover from a print file must be converted to RGB, not merely re-saved; check the colours after converting.

## `cover.pixels.min`

Each side of the cover image is at least the minimum (warning).

Supply a larger cover, from the source artwork, so that it is at least `min_width` wide and `min_height` high. Never enlarge a small image to pass: the retailer judges the result, and so does the reader.

## `cover.pixels.max`

No side of the cover image exceeds the maximum, nor its pixel count the most a retailer takes inside the book (warning).

Scale the cover down so its longer side is at most `max_side` pixels and its width times height at most `max_pixels`, keeping its proportions; re-export from the source artwork rather than recompressing a compressed file.

## `cover.dpi`

The cover image states its density, at least 300 pixels per inch (notice).

Re-export the cover from its source artwork at 300 pixels per inch or more. Changing the stated density alone, without the pixels, satisfies the check and nothing else: `cover.pixels.min` is the size that matters.

## `nav.toc.present`

A nav document with a toc nav exists and is in the manifest with properties="nav" (failure).

Declare exactly one manifest item with `properties="nav"`, an XHTML document in the container, and give that document a `nav` with `epub:type="toc"` holding the contents as an `ol` of links.

## `nav.toc.complete`

Every spine document is reached from the contents, by its first section (failure).

Add a contents link to each spine document the contents misses, to its first section by its file and id (or to the file when it has none).

## `nav.toc.mirrors-interior`

Where the content has its own contents section, the navigation document's contents holds every entry of it (warning).

Add the missing entries to the navigation document's contents, or generate both from the same headings so they cannot drift.

## `nav.toc.targets`

Every navigation link names a file and fragment the publication has; a contents link names a section, nav or aside (failure).

Point each navigation link at a file the container holds and an id its document has; point each contents link at the section (or `nav`, `aside`, `body`) itself, not at its heading.

## `nav.toc.hierarchy`

A chapter that follows a part in the content is nested under it in the contents (warning).

Nest each chapter's contents link inside the list item of the part it belongs to (`li > a` for the part, then an `ol` of its chapters).

## `nav.toc.hidden`

The contents nav is not hidden (failure).

Remove `hidden` from the `toc` nav. If it is not to be shown in the reading order, leave the navigation document out of the spine, not the contents out of sight.

## `nav.landmarks.present`

A landmarks nav names each required landmark (failure).

Add a `nav` with `epub:type="landmarks"` and `hidden` to the navigation document, with one link for each landmark the profile requires (`bodymatter`, where the reading begins, always), each link carrying that `epub:type`.

## `nav.pagelist.present`

Where interior page breaks exist, a page-list nav exists and is complete (failure).

Add a `nav` with `epub:type="page-list"` that links every page break in the content by its file and id, and nothing else. When the content has no page breaks, there is nothing to add.

## `nav.pagelist.labels`

Each page-list entry is labelled with its page break's bare page value (failure).

Make each page-list link's text the page's bare number, exactly as its page break's label: `iv`, `27`. Not "Page 27", and no full stop.

## `nav.pagelist.order`

Page-list entries are in reading order, with page values rising (warning).

Reorder the page list so its links follow the reading order, and fix any label out of sequence; an entry out of order usually means a page break in the wrong place in the content.

## `nav.loi-lot.required`

Captioned figures and tables each have an entry in a loi or lot nav (failure).

Add a list of illustrations (`nav` with `epub:type="loi"`) when the book has captioned figures, and a list of tables (`lot`) when it has captioned tables, each linking every figure or table by its id.

## `nav.backlinks`

No navigation link carries role doc-backlink (warning).

Remove `role="doc-backlink"` from navigation links. A backlink is the link from a note back to its reference, and belongs in the note, not in the contents.

## `fig.image.format`

Every image but the cover is JPEG, PNG, SVG or GIF, with the media type its bytes are (failure).

Convert the image to PNG (line art, text, screenshots) or JPEG (photographs), and give the manifest item the media type of the file it names.

## `fig.image.mode`

Every raster image but the cover is RGB or greyscale; transparency is a notice (failure).

Convert a CMYK or Lab image to RGB (sRGB) from its source, and check the colours after converting. For a transparent image, flatten it onto the page colour, or keep it where the transparency is meant and the notice is accepted.

## `fig.image.pixels`

No raster image but the cover (cover.pixels.max's) has more than 5.6 million pixels (warning).

Scale the image down so its width times height is at most `max_pixels`, from its source, keeping its proportions. Apple suggests 1.5 times the size it is shown at; for a full-page image that is well under the limit.

## `fig.image.dpi`

Every raster image's header can be read; one that cannot is a corrupt file (failure).

Replace the file with a good export from the image's source; a file cut short in transfer is the usual cause, so copy it again before re-exporting.

## `fig.image.svg-fonts`

An SVG image's text is outlined or names a font the package embeds (warning).

Outline the text in the drawing program (convert it to paths), keeping a text alternative on the image, or set it in a font the package embeds and name that family.

## `css.identity`

The linked house stylesheet is the one the profile hashes, after line-ending normalisation (failure).

Replace the stylesheet with the house's own file, unedited, as the profile names it. Put a title's own rules in a separate per-title stylesheet (`css.per-title`) instead of editing the house's.

## `css.version-comment`

The house stylesheet's version comment is the profile's (warning).

Use the house stylesheet the profile names, whose first line is its version comment. Do not edit the comment to match: a stylesheet that says it is a version it is not is the defect.

## `css.vendor-extra`

A document links at most one stylesheet besides the house and fonts stylesheets (failure).

Link the house stylesheet, its fonts stylesheet, and at most one other; merge any further stylesheets into that one.

## `css.per-title`

A title's own stylesheet is reported with its hash and the selectors the vocabulary does not reach (notice).

Nothing to repair: the notice records the title's own stylesheet. Keep it small; a selector no vocabulary entry reaches is usually a class the content should not have.

## `css.inline`

No style attribute and no style element in a content document (failure).

Delete each `style` element and `style` attribute. If the look matters, it belongs to a vocabulary entry: use the entry's class, and let the house stylesheet style it.

## `css.units`

Font sizes are relative, rem only where the profile allows it, and media queries only for a medium a target allows (warning).

Set font sizes in `em` or `%`, relative to the body text. Move what a media query does into the default rules, or into a query of a media type the house's targets read.

## `struct.entities`

No named character reference but XML's five, and no ligature code point, in a content document's bytes (failure).

Write the character itself in UTF-8 (a no-break space, an em dash) or as a numeric reference (`&#160;`). Replace each ligature code point with the letters it stands for (`ﬁ` with `fi`) and leave ligatures to the font, which sets them where the stylesheet allows (`font-variant-ligatures`).

## `struct.ids.unique`

Every id is used once across the reading order, and every ARIA reference names an id of its document (failure).

Give each element its own id; where two documents share one, rename the later and every link to it. Point each ARIA reference at an id of the same document, or remove it.

## `note.orphans`

Every note has a note reference to it, and every note reference that resolves resolves to a note (warning).

Link each note from its place in the text with a note reference (`<a epub:type="noteref" role="doc-noteref" href="#note-id">`), or remove a note the text no longer refers to; point each note reference at the note itself, not at a paragraph inside it or near it.

## `link.internal.resolve`

Every link within the publication names a file it holds and an id of it; a link within its own file is the fragment alone (failure).

Point the link at an id the target document has, adding the id to the element the link means, or remove the link. Within one file, write the fragment alone (`#s1`).

## `index.generated`

Every index carries its generator's marker, and its text and locators are what the generator wrote (warning).

Make the correction in the index entries of the source and generate the index again, which writes a new marker. An index made by hand, with no entries behind it, is converted to entries first.

## `table.as-text`

Each table is measured; one over the profile's rows, columns, cells or characters is reported with its measure (notice).

Split a long table into tables of fewer rows, each with its header row; split a wide one by columns, repeating the row headers; or, where the data reads as well in sentences or a list, set it as text. Keep it an HTML table rather than an image.
