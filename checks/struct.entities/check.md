# struct.entities

A content document writes its characters as characters: no named character reference but XML's five, and no ligature code point.

## What is examined

The bytes of every XHTML document of the manifest, read before the document is parsed: each named character reference (`&name;`) other than `&amp;`, `&lt;`, `&gt;`, `&quot;` and `&apos;`, and each code point from U+FB00 to U+FB06 (the Latin ligatures ff, fi, fl, ffi, ffl, long s t and st of the Alphabetic Presentation Forms block). Numeric references (`&#160;`, `&#x2014;`) are characters and pass. The bytes are read as they are, so a reference inside a comment is counted too.

## Parameters

None.

## The finding

At most two findings per document, at the line of the first occurrence: one naming the named references it uses, one naming the ligature code points it holds, each with the count. The finding names the references and code points, never the text around them.

## Citation

XML 1.0 §4.6 (predefined entities) and EPUB 3.3 §6.1 (XHTML content documents use the XML syntax): an XHTML content document has no DTD to define `&nbsp;` or `&mdash;`, so a named reference other than XML's five makes the document unreadable to an XML parser. DAISY Knowledge Base, html/text: a ligature code point is a presentation form; a screen reader may not read it as the letters, and search and hyphenation do not find the word.

## Severity

`failure`, weight 1: a named reference stops the document from being read at all, and a ligature breaks the words it is in for search and for speech.

## Repair

Write the character itself in UTF-8 (a no-break space, an em dash) or as a numeric reference (`&#160;`). Replace each ligature code point with the letters it stands for (`ﬁ` with `fi`) and leave ligatures to the font, which sets them where the stylesheet allows (`font-variant-ligatures`).

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the first `fi` in the text of the first document of the reading order that has one is the ligature U+FB01. A named reference would make the document unreadable, and every check that reads it would report that too, so the fixture proves the ligature half; the named references are proven by the unit test of `named_references`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
