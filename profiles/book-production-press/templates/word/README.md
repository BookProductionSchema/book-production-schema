# Book Production Press: the Word templates

The house's Word templates and their style manifest. Every file here is generated from the house profile, `../../book-production-press.yaml`; none is edited by hand, and the next release regenerates them. The templates are generated from the standard's one skeleton (`templates/word/skeleton.dotx`), which carries every style of the base with its design; a template here has the styles of the entries the house keeps, each with that design, and no others. The design is made on the base exemplar's manuscript and reaches these templates through the skeleton (`templates/word/README.md`, "Where the design comes from"): a style is not designed here, and a template saved by hand in Word is written over at the next generation.

| File | What it is |
|---|---|
| `manifest.yaml` | every Word style the house implies, its type, the style it is based on, the outline level of a section's opening style, the entry it carries and the section code beside it; and the house's keyboard shortcuts |
| `styles.md` | the same styles as a map for a designer: what each base style is based on, the styles based directly on each, which base styles the styles pane does not show, and the order to design in |
| `book-production-press.dotx` | the platform-neutral template, which the profile's `templates.word` names: every style, no shortcuts |
| `book-production-press-windows.dotx` | the same styles, with the shortcuts for Word on Windows |
| `book-production-press-mac.dotx` | the same styles, with the shortcuts for Word on a Mac |

## Which template to use

- **Word on Windows:** `book-production-press-windows.dotx`.
- **Word on a Mac:** `book-production-press-mac.dotx`.
- **Anything else** (another word processor, a conversion vendor's tools, a script): `book-production-press.dotx`. Its styles are the same; only the shortcuts are missing.

A manuscript written in one platform's template opens and converts the same in the other's: the styles are identical, and the shortcuts belong to the template, not to the document.

## The shortcuts

The house states no shortcut of its own. Its templates carry the base's five, each taking over the keys Word itself gives the formatting, so that the keys every writer presses apply a style the conversion keeps and never direct formatting it must guess at.

| Style | What it is for | Windows | Mac |
|---|---|---|---|
| `Strong` | strong emphasis, set bold (a character style) | Ctrl+B | Command+B |
| `Emphasis` | emphasis, set italic (a character style) | Ctrl+I | Command+I |
| `Small Caps` | small capitals (a character style) | Ctrl+Shift+K | Command+Shift+K |
| `Superscript` | a superscript (a character style) | Ctrl+Shift+= | Command+Shift+= |
| `Subscript` | a subscript (a character style) | Ctrl+= | Command+= |

The shortcuts are the profile's `templates.word.shortcuts`, the base's and any the house adds; to change them, change the profile, and the templates are regenerated from it. A check of the templates against the profile compares the styles of each and the shortcuts of each platform's, and reports a shortcut a template lacks (`word.shortcut.missing`) or binds to other keys (`word.shortcut.different`). The templates carry no macros: no working editor has asked for one.
