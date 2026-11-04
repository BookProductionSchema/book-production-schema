# checks

The check catalogue (D39). One folder per check the base profile names in `audit.checks`, by id:

```
checks/nav.toc.present/
  check.md       what is examined, how each parameter applies, what counts as the finding,
                 the public citation, why the severity, how a finding is repaired
  failing/       a package that must produce the finding
  passing/       a package that must not
```

Conformance to the Book Production Schema is defined by this catalogue and its fixtures, not by any one implementation. Kruxia Production implements it; so may anyone else. A check that cannot be specified and proven this way does not belong in the base profile. The grammar, the Schematron generated from the profile and the metadata policy are the rest of conformance, and they run with open tools.

The fixtures are generated, never written by hand: `passing/` is the catalogue's minimal EPUB, which passes every check of the base, and `failing/` is that EPUB with the check's own degradation applied, so each pair differs in exactly what the check examines. Kruxia regenerates them from the base profile (`pubstandard check-fixtures`, part of `just standard`) and its tests run every check over both; like every generated file here they are the standard's own artefacts, complete as they stand (D44). `check.md` is written by hand. Its "Repair" section says what a finding means to the person or agent who must fix it; the open skill gathers them (`skills/book-production-schema/references/fixing.md`, M2-S11).
