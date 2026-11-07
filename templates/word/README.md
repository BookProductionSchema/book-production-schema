# templates/word

The base Word template and its style manifest. The template's styles come from the profile and are checked against it; a house template is generated the same way rather than edited by hand.

| File | Written | What it is |
|---|---|---|
| `skeleton.dotx` | once, by hand | a plain template: US Letter, one-inch margins, Times New Roman 12 pt, and only the four defaults Word requires (Normal, Default Paragraph Font, Normal Table, No List). Written part by part from the Office Open XML specification (ISO/IEC 29500), then opened and saved once in Word (16.0, 2 November 2026), which added its theme, font table and web settings and kept the four default styles. A house that wants its own page setup or a designer's type replaces this file and regenerates |
| `manifest.yaml` | generated | every Word style the profile implies: its name, type, the style it is based on, the outline level of a section's opening style, the entry it carries and the section code beside it |
| `bps-base.dotx` | generated | the skeleton with every manifest style added |

Both generated files name the profile they come from, and the next release regenerates them. A template conforms when it carries every style of the manifest with the manifest's name, type, base style and outline level; a check of a template against the profile reports any style missing, different, or not named by the profile. Generating a template from the skeleton keeps what it does not own: a designer's fonts, sizes and spacing on a style survive, and only the name, type, base style and outline level are set from the profile.

## How editorial uses it

- **The styles pane.** Every paragraph and run is styled by name: `Text`, `Text First`, `Chapter Title`, `Box Text First`, `Emphasis`. A style's name is its feature, role and modifier, so the styles of a box sort together. A paragraph styled with a name the profile does not know is reported by the converter with a count (`ingest.style.unmapped`).
- **Sections, by any of three marks.** A section opens with its composed title style (`Chapter Title`, `Box Title`); or with a code in its own paragraph of the `Section` style (`<chapter 1>`, `<box Tip>` … `</box>`), where the code is the entry's name; or, in a manuscript nobody styled, with Word's own section breaks and the outline levels of its headings. The converter reads all three, a code first. The opening styles carry outline levels (1 for a chapter, 2 to 5 for `Head A` to `Head D`), so Word's navigation pane shows the book's outline.
- **Word's own features.** Footnotes and endnotes, bookmarks for cross-reference targets, hyperlinks, comments and tracked changes are Word's, used as Word users already use them; the converter carries each one (comments and revisions are counted and reported, never refused).
- **What not to type.** Chapter, figure and table numbers are generated, as are the words "Part", "Chapter", "Figure"; page numbers and the page markers come back from the typeset book; a list is a list style, not a typed number and a tab.

The base template has no macros, and two keyboard shortcuts: the keys every writer presses for bold and italic, `Ctrl+B` and `Ctrl+I` on Windows and `Cmd+B` and `Cmd+I` on a Mac, are bound to the `Strong` and `Emphasis` character styles, so that emphasis typed the usual way is a style the conversion keeps and never direct formatting it must guess at. They are carried by the platform templates beside the neutral one, `bps-base-windows.dotx` and `bps-base-mac.dotx`. A house that states shortcuts in `templates.word.shortcuts` gets the same, one template per platform with Word's key map customisations written in (`<house>-windows.dotx`, `<house>-mac.dotx`), all from this skeleton; Book Production Press's are in `profiles/book-production-press/templates/word/`.
