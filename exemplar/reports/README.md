# The exemplar's reports

The last clean run of the exemplar's EPUB, `../epub/book-production-schema.epub`, through the reference implementation's `verify` workflow (M3-S12): submitted on 4 November 2026 through Kruxia Production's `POST /api/v1/submissions` under the house profile by name, `book-production-press` (resolved profile `ef75f5bfead15dc23df58a26c744b714fd35f407bf6294c9874f8506ead19bbe`), with the test ISBN `9780000000019`. The determination is `clean`.

| Path | What it is |
|---|---|
| `report.html` | the HTML report of that submission |
| `stages/<stage>/stage.json` | each stage's output: `scan` (ClamAV 1.5.4, signatures 2 November 2026), `unpack`, `epubcheck` (EPUBCheck 5.4.0), `ace` (DAISY Ace 1.4.6), `schema` (the house's grammar and Schematron), `audit` (the house's checks) and `determine` |
| `twins.md` | the determination of each of the exemplar's degraded twins through the same path |

Every stage passes with no finding but Ace's one warning, which the base carries by design: a notice box's role is `note`, since ARIA in HTML allows no `doc-notice` on an aside. These files are regenerated when the exemplar or its house changes; they are evidence of a run, not inputs to one.
