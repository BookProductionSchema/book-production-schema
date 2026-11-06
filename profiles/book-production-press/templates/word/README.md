# Book Production Press: the Word templates

The house's Word templates and their style manifest. Every file here is generated from the house profile, `../../book-production-press.yaml`; none is edited by hand, and the next release regenerates them. The templates are the standard's one saved skeleton (`templates/word/skeleton.dotx`, saved once in Word 16) with every style of the resolved profile added: the base's and the house's.

| File | What it is |
|---|---|
| `manifest.yaml` | every Word style the house implies, its type, the style it is based on, the outline level of a section's opening style, the entry it carries and the section code beside it; and the house's keyboard shortcuts |
| `book-production-press.dotx` | the platform-neutral template, which the profile's `templates.word` names: every style, no shortcuts |
| `book-production-press-windows.dotx` | the same styles, with the shortcuts for Word on Windows |
| `book-production-press-mac.dotx` | the same styles, with the shortcuts for Word on a Mac |

## Which template to use

- **Word on Windows:** `book-production-press-windows.dotx`.
- **Word on a Mac:** `book-production-press-mac.dotx`.
- **Anything else** (another word processor, a conversion vendor's tools, a script): `book-production-press.dotx`. Its styles are the same; only the shortcuts are missing.

A manuscript written in one platform's template opens and converts the same in the other's: the styles are identical, and the shortcuts belong to the template, not to the document.

## The shortcuts

Each applies one of the house's styles to the paragraph or the selected text, as choosing it from the styles pane does. The keys are the three modifiers together with one letter, which Word's own shortcuts leave free for these letters: Microsoft's list of Word's keyboard shortcuts (support.microsoft.com, "Keyboard shortcuts in Word") gives Ctrl+Alt+Shift with a letter only for S on Windows (the Styles pane), and Command+Option+Shift with a letter only for L on a Mac (a `LISTNUM` field).

| Style | What it is for | Windows | Mac |
|---|---|---|---|
| `Code Listing` | a code listing, line for line (a paragraph style) | Ctrl+Alt+Shift+P | Command+Option+Shift+P |
| `Code` | code in the running text (a character style) | Ctrl+Alt+Shift+C | Command+Option+Shift+C |
| `Code Name` | the name of an element, attribute, class, field or style (a character style) | Ctrl+Alt+Shift+N | Command+Option+Shift+N |
| `Term` | the defining instance of a term (a character style) | Ctrl+Alt+Shift+T | Command+Option+Shift+T |
| `Specification Excerpt` | the opening of words quoted from a public specification (a paragraph style) | Ctrl+Alt+Shift+X | Command+Option+Shift+X |

P is for program text, X for excerpt. On a keyboard where Ctrl+Alt is AltGr (many European layouts), Ctrl+Alt+Shift with a letter may type a character instead; an editor whose layout does this assigns other keys in Word's Customize Keyboard dialogue, saved in their own Normal template, and the house template is unchanged.

The shortcuts are the profile's `templates.word.shortcuts`; to change them, change the profile, and the templates are regenerated from it. A check of the templates against the profile compares the styles of each and the shortcuts of each platform's, and reports a shortcut a template lacks (`word.shortcut.missing`) or binds to other keys (`word.shortcut.different`). The templates carry no macros: no working editor has asked for one.
