# checks

The check catalogue (D39). One folder per check the base profile names in `audit.checks`, by id:

```
checks/nav.toc.present/
  check.md       what is examined, how each parameter applies, what counts as the finding,
                 the public citation, why the severity
  failing/       a package that must produce the finding
  passing/       a package that must not
```

Conformance to the Book Production Schema is defined by this catalogue and its fixtures, not by any one implementation. Kruxia Production implements it; so may anyone else. A check that cannot be specified and proven this way does not belong in the base profile. The grammar, the Schematron generated from the profile and the metadata policy are the rest of conformance, and they run with open tools.
