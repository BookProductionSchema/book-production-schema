---
name: book-production-schema
description: Use when writing, checking or repairing a book package to the Book Production Schema (BPS), or reading a BPS profile, the data that says what a publisher's house requires. Open, free and Apache-licensed; needs no Kruxia service.
---

# The Book Production Schema

The Book Production Schema is an open standard for producing books: a vocabulary of what each part of a book is, a canonical XML package that carries it, and profiles in which a publisher states what its house requires. A profile extends the base profile and changes only what the house changes.

This is the first version of the skill. It teaches the profile format. The vocabulary, the package, the extension namespace, the Word style mapping and how to run the checks arrive as references when the standard generates them.

## Reading a profile

A profile is YAML. Read [the profile format](references/profile-format.md) for every section: what it extends, its vocabulary and patches, its metadata policy, its stylesheets and templates, and its audit (the checks, their severities and how a submission is judged).

- `extends` names the parent by path or by hash; a house changes its parent only through patches.
- Every rule carries its public citation: EPUB 3.3, EPUB Accessibility 1.1, WCAG 2.2, DPUB-ARIA, the DAISY Knowledge Base, or a retailer's published requirements.
- A profile is identified by the hash of its resolved form, so two parties can agree on exactly which house rules a book was checked against.

## The licence

The standard and this skill are Apache 2.0. Use them in any tool.
