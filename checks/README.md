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
