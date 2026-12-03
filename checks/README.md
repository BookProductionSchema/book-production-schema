# checks

The check catalogue. One folder per check the base profile names in `audit.checks`, by id:

```
checks/nav.toc.present/
  check.md       what is examined, how each parameter applies, what counts as the finding,
                 the public citation, why the severity, how a finding is repaired
  failing/       a package that must produce the finding
  passing/       a package that must not
```

Conformance to the Book Production Schema is defined by this catalogue and its fixtures: an audit implements a check when it examines what the check's `check.md` says, reports the finding on the failing fixture and reports nothing under the check's id on the passing one. A check that cannot be specified and proven this way does not belong in the base profile. The rest of conformance is the grammar (`grammar/base.rnc`, run with Jing) and the Schematron generated from the profile (`grammar/schematron/base.sch`, compiled with SchXslt2 and run with Saxon-HE); the profile's metadata policy is reported through this catalogue, as `pkg.metadata.required`.

The fixtures are generated from the base profile, never written by hand: `passing/` is the catalogue's minimal EPUB, which passes every check of the base, and `failing/` is that EPUB with the check's own degradation applied, so each pair differs in exactly what the check examines; each `check.md` names its degradation. Like every generated file here they are the standard's own artefacts, complete as they stand, and the next release regenerates them. `check.md` is written by hand. Its "Repair" section says what a finding means to the person or agent who must fix it; the open skill gathers the Repair sections in `skills/book-production-schema/references/fixing.md`.

## The ingest checks

A folder named `ingest.<area>.<name>` specifies a finding a converter raises on a manuscript, before there is an EPUB to audit. Its `check.md` has the same sections. Its failing fixture is a manuscript, `failing/manuscript.docx`: the base specimen's manuscript (`exemplar/base/manuscript/`) with the one thing done to it that the page names. The passing fixture is the specimen's manuscript itself, which is not copied. A converter implements the check when it raises the finding on the failing manuscript, raises no other finding there that it does not raise on the passing one, and raises none of that rule on the passing one beyond what the page allows. The fixtures and the pages are generated; none is edited by hand.

One ingest check is raised of a submission and not of its manuscript alone: `ingest.cover.missing`, a book whose manuscript carries no cover and which is handed none. No manuscript by itself raises it, so its fixtures are submissions, each a folder holding what is handed over: `failing/manuscript.docx`, the base specimen's manuscript with its cover taken out and nothing beside it, and `passing/`, the same manuscript with the cover beside it, its image (`cover.png`) and its description (`cover.txt`). A converter implements the check when it raises the finding on the failing submission and not on the passing one, whose package has the cover's document, and raises nothing else that differs between the two.

One ingest check is raised only once a converter has made the generated matter: `ingest.contents.differs`, a contents, a part's contents or a list typed in the manuscript that differs from the one made from the book. Reading the manuscript does not raise it, since the typed entries are set aside as they are read; making the contents does. A converter implements it when, having converted the failing manuscript and made its contents, it raises the finding, raises none of it on the passing one, and raises nothing else that differs between the two. Its finding is a notice under any profile, and keeps the words it is about beside it as an excerpt, not in its message.

These checks are not yet rows of the base profile's `audit.checks`: an audit of an EPUB cannot run them, and the profile format has no way yet to say which stage a check belongs to. Until it does, a profile sets their severity or disables them by id, as for any rule.
