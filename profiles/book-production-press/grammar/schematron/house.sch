<?xml version="1.0" encoding="UTF-8"?>
<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->
<schema xmlns="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt3">
  <title>book-production-press 0.2.0</title>
  <ns prefix="h" uri="http://www.w3.org/1999/xhtml"/>
  <ns prefix="epub" uri="http://www.idpf.org/2007/ops"/>
  <ns prefix="bps" uri="https://bookproductionschema.org/ns"/>
  <ns prefix="math" uri="http://www.w3.org/1998/Math/MathML"/>
  <ns prefix="xs" uri="http://www.w3.org/2001/XMLSchema"/>
  <pattern id="pattern.vocab.cover.labelled">
    <rule context="h:section[contains-token(@class, &quot;cover&quot;)]">
      <assert id="vocab.cover.labelled" role="failure" properties="citation.vocab.cover.labelled check.vocab.cover.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`cover` (section.cover) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover.required">
    <rule context="h:section[contains-token(@class, &quot;cover&quot;)]">
      <assert id="vocab.cover.required" role="failure" properties="citation.vocab.cover.required check.vocab.cover.required" test="exists(.//*[self::h:img[contains-token(@class, &quot;cover&quot;)]])">`cover` (section.cover) holds `cover-image`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover.heading">
    <rule context="h:section[contains-token(@class, &quot;cover&quot;)]">
      <assert id="vocab.cover.heading" role="failure" properties="citation.vocab.cover.heading check.vocab.cover.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`cover` (section.cover) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover-image.attribute.epub-type">
    <rule context="h:img[contains-token(@class, &quot;cover&quot;)]">
      <assert id="vocab.cover-image.attribute.epub-type" role="failure" properties="citation.vocab.cover-image.attribute.epub-type check.vocab.cover-image.attribute.epub-type" test="contains-token(@epub:type, &quot;cover&quot;)">`cover-image` (img.cover) carries epub:type `cover`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover-image.attribute.role">
    <rule context="h:img[contains-token(@class, &quot;cover&quot;)]">
      <assert id="vocab.cover-image.attribute.role" role="failure" properties="citation.vocab.cover-image.attribute.role check.vocab.cover-image.attribute.role" test="contains-token(@role, &quot;doc-cover&quot;)">`cover-image` (img.cover) carries role `doc-cover`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-page.attribute.epub-type">
    <rule context="h:section[contains-token(@class, &quot;title-page&quot;)]">
      <assert id="vocab.title-page.attribute.epub-type" role="failure" properties="citation.vocab.title-page.attribute.epub-type check.vocab.title-page.attribute.epub-type" test="contains-token(@epub:type, &quot;titlepage&quot;)">`title-page` (section.title-page) carries epub:type `titlepage`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-page.labelled">
    <rule context="h:section[contains-token(@class, &quot;title-page&quot;)]">
      <assert id="vocab.title-page.labelled" role="failure" properties="citation.vocab.title-page.labelled check.vocab.title-page.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`title-page` (section.title-page) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-page.heading">
    <rule context="h:section[contains-token(@class, &quot;title-page&quot;)]">
      <assert id="vocab.title-page.heading" role="failure" properties="citation.vocab.title-page.heading check.vocab.title-page.heading" test="exists((*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1] | *[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = (&quot;title&quot;)])">`title-page` (section.title-page) opens with its heading, one of `title-page-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.attribute.epub-type">
    <rule context="h:section[contains-token(@class, &quot;copyright&quot;)]">
      <assert id="vocab.copyright.attribute.epub-type" role="failure" properties="citation.vocab.copyright.attribute.epub-type check.vocab.copyright.attribute.epub-type" test="contains-token(@epub:type, &quot;copyright-page&quot;)">`copyright` (section.copyright) carries epub:type `copyright-page`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.labelled">
    <rule context="h:section[contains-token(@class, &quot;copyright&quot;)]">
      <assert id="vocab.copyright.labelled" role="failure" properties="citation.vocab.copyright.labelled check.vocab.copyright.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`copyright` (section.copyright) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.allowed">
    <rule context="h:section[contains-token(@class, &quot;copyright&quot;)]">
      <assert id="vocab.copyright.allowed" role="failure" properties="citation.vocab.copyright.allowed check.vocab.copyright.allowed" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:span[contains-token(@class, &quot;pagebreak&quot;)]] or $c[self::h:p[contains-token(@class, &quot;text&quot;)] or self::h:span[contains-token(@class, &quot;pagebreak&quot;)]])">`copyright` (section.copyright) holds only `copyright-text` or `pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.heading">
    <rule context="h:section[contains-token(@class, &quot;copyright&quot;)]">
      <assert id="vocab.copyright.heading" role="failure" properties="citation.vocab.copyright.heading check.vocab.copyright.heading" test="exists((*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1] | *[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = (&quot;title&quot;)])">`copyright` (section.copyright) opens with its heading, one of `copyright-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.attribute.epub-type">
    <rule context="h:nav[contains-token(@class, &quot;toc&quot;)]">
      <assert id="vocab.toc.attribute.epub-type" role="failure" properties="citation.vocab.toc.attribute.epub-type check.vocab.toc.attribute.epub-type" test="contains-token(@epub:type, &quot;toc&quot;)">`toc` (nav.toc) carries epub:type `toc`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.attribute.role">
    <rule context="h:nav[contains-token(@class, &quot;toc&quot;)]">
      <assert id="vocab.toc.attribute.role" role="failure" properties="citation.vocab.toc.attribute.role check.vocab.toc.attribute.role" test="contains-token(@role, &quot;doc-toc&quot;)">`toc` (nav.toc) carries role `doc-toc`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.labelled">
    <rule context="h:nav[contains-token(@class, &quot;toc&quot;)]">
      <assert id="vocab.toc.labelled" role="failure" properties="citation.vocab.toc.labelled check.vocab.toc.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`toc` (nav.toc) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.required">
    <rule context="h:nav[contains-token(@class, &quot;toc&quot;)]">
      <assert id="vocab.toc.required" role="failure" properties="citation.vocab.toc.required check.vocab.toc.required" test="exists(.//*[self::h:ol[contains-token(@class, &quot;list&quot;)]])">`toc` (nav.toc) holds `toc-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.allowed">
    <rule context="h:nav[contains-token(@class, &quot;toc&quot;)]">
      <assert id="vocab.toc.allowed" role="failure" properties="citation.vocab.toc.allowed check.vocab.toc.allowed" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:span[contains-token(@class, &quot;pagebreak&quot;)]] or $c[self::h:ol[contains-token(@class, &quot;list&quot;)]])">`toc` (nav.toc) holds only `toc-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.heading">
    <rule context="h:nav[contains-token(@class, &quot;toc&quot;)]">
      <assert id="vocab.toc.heading" role="failure" properties="citation.vocab.toc.heading check.vocab.toc.heading" test="exists((*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1] | *[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = (&quot;title&quot;)])">`toc` (nav.toc) opens with its heading, one of `toc-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.attribute.epub-type">
    <rule context="h:section[contains-token(@class, &quot;introduction&quot;)]">
      <assert id="vocab.introduction.attribute.epub-type" role="failure" properties="citation.vocab.introduction.attribute.epub-type check.vocab.introduction.attribute.epub-type" test="contains-token(@epub:type, &quot;introduction&quot;)">`introduction` (section.introduction) carries epub:type `introduction`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.attribute.role">
    <rule context="h:section[contains-token(@class, &quot;introduction&quot;)]">
      <assert id="vocab.introduction.attribute.role" role="failure" properties="citation.vocab.introduction.attribute.role check.vocab.introduction.attribute.role" test="contains-token(@role, &quot;doc-introduction&quot;)">`introduction` (section.introduction) carries role `doc-introduction`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.labelled">
    <rule context="h:section[contains-token(@class, &quot;introduction&quot;)]">
      <assert id="vocab.introduction.labelled" role="failure" properties="citation.vocab.introduction.labelled check.vocab.introduction.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`introduction` (section.introduction) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.heading">
    <rule context="h:section[contains-token(@class, &quot;introduction&quot;)]">
      <assert id="vocab.introduction.heading" role="failure" properties="citation.vocab.introduction.heading check.vocab.introduction.heading" test="exists((*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1] | *[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = (&quot;title&quot;)])">`introduction` (section.introduction) opens with its heading, one of `introduction-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.attribute.epub-type">
    <rule context="h:section[contains-token(@class, &quot;chapter&quot;)]">
      <assert id="vocab.chapter.attribute.epub-type" role="failure" properties="citation.vocab.chapter.attribute.epub-type check.vocab.chapter.attribute.epub-type" test="contains-token(@epub:type, &quot;chapter&quot;)">`chapter` (section.chapter) carries epub:type `chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.attribute.role">
    <rule context="h:section[contains-token(@class, &quot;chapter&quot;)]">
      <assert id="vocab.chapter.attribute.role" role="failure" properties="citation.vocab.chapter.attribute.role check.vocab.chapter.attribute.role" test="contains-token(@role, &quot;doc-chapter&quot;)">`chapter` (section.chapter) carries role `doc-chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.labelled">
    <rule context="h:section[contains-token(@class, &quot;chapter&quot;)]">
      <assert id="vocab.chapter.labelled" role="failure" properties="citation.vocab.chapter.labelled check.vocab.chapter.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`chapter` (section.chapter) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.heading">
    <rule context="h:section[contains-token(@class, &quot;chapter&quot;)]">
      <assert id="vocab.chapter.heading" role="failure" properties="citation.vocab.chapter.heading check.vocab.chapter.heading" test="exists((*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1] | *[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = (&quot;title&quot;)])">`chapter` (section.chapter) opens with its heading, one of `chapter-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.attribute.epub-type">
    <rule context="h:section[contains-token(@class, &quot;bibliography&quot;)]">
      <assert id="vocab.bibliography.attribute.epub-type" role="failure" properties="citation.vocab.bibliography.attribute.epub-type check.vocab.bibliography.attribute.epub-type" test="contains-token(@epub:type, &quot;bibliography&quot;)">`bibliography` (section.bibliography) carries epub:type `bibliography`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.attribute.role">
    <rule context="h:section[contains-token(@class, &quot;bibliography&quot;)]">
      <assert id="vocab.bibliography.attribute.role" role="failure" properties="citation.vocab.bibliography.attribute.role check.vocab.bibliography.attribute.role" test="contains-token(@role, &quot;doc-bibliography&quot;)">`bibliography` (section.bibliography) carries role `doc-bibliography`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.labelled">
    <rule context="h:section[contains-token(@class, &quot;bibliography&quot;)]">
      <assert id="vocab.bibliography.labelled" role="failure" properties="citation.vocab.bibliography.labelled check.vocab.bibliography.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`bibliography` (section.bibliography) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.heading">
    <rule context="h:section[contains-token(@class, &quot;bibliography&quot;)]">
      <assert id="vocab.bibliography.heading" role="failure" properties="citation.vocab.bibliography.heading check.vocab.bibliography.heading" test="exists((*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1] | *[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = (&quot;title&quot;)])">`bibliography` (section.bibliography) opens with its heading, one of `bibliography-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography-entry.attribute.epub-type">
    <rule context="h:p[contains-token(@class, &quot;entry&quot;)][ancestor::h:section[contains-token(@class, &quot;bibliography&quot;)]]">
      <assert id="vocab.bibliography-entry.attribute.epub-type" role="failure" properties="citation.vocab.bibliography-entry.attribute.epub-type check.vocab.bibliography-entry.attribute.epub-type" test="contains-token(@epub:type, &quot;biblioentry&quot;)">`bibliography-entry` (section.bibliography p.entry) carries epub:type `biblioentry`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.about-the-author.attribute.epub-type">
    <rule context="h:section[contains-token(@class, &quot;about-the-author&quot;)]">
      <assert id="vocab.about-the-author.attribute.epub-type" role="failure" properties="citation.vocab.about-the-author.attribute.epub-type check.vocab.about-the-author.attribute.epub-type" test="contains-token(@epub:type, &quot;contributors&quot;)">`about-the-author` (section.about-the-author) carries epub:type `contributors`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.about-the-author.labelled">
    <rule context="h:section[contains-token(@class, &quot;about-the-author&quot;)]">
      <assert id="vocab.about-the-author.labelled" role="failure" properties="citation.vocab.about-the-author.labelled check.vocab.about-the-author.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`about-the-author` (section.about-the-author) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.about-the-author.heading">
    <rule context="h:section[contains-token(@class, &quot;about-the-author&quot;)]">
      <assert id="vocab.about-the-author.heading" role="failure" properties="citation.vocab.about-the-author.heading check.vocab.about-the-author.heading" test="exists((*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1] | *[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = (&quot;title&quot;)])">`about-the-author` (section.about-the-author) opens with its heading, one of `about-the-author-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.section.labelled">
    <rule context="h:section[contains-token(@class, &quot;section&quot;)]">
      <assert id="vocab.section.labelled" role="failure" properties="citation.vocab.section.labelled check.vocab.section.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`section` (section.section) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.section.heading">
    <rule context="h:section[contains-token(@class, &quot;section&quot;)]">
      <assert id="vocab.section.heading" role="failure" properties="citation.vocab.section.heading check.vocab.section.heading" test="exists((*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1] | *[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = (&quot;head-a&quot;, &quot;head-b&quot;)])">`section` (section.section) opens with its heading, one of `head-a` or `head-b`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.number.required">
    <rule context="h:span[contains-token(@class, &quot;number&quot;)]">
      <assert id="vocab.number.required" role="failure" properties="citation.vocab.number.required check.vocab.number.required" test="exists(.//*[self::h:span[contains-token(@class, &quot;ordinal&quot;)]])">`number` (span.number) holds `ordinal`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.label.attribute.epub-type">
    <rule context="h:span[contains-token(@class, &quot;label&quot;)]">
      <assert id="vocab.label.attribute.epub-type" role="failure" properties="citation.vocab.label.attribute.epub-type check.vocab.label.attribute.epub-type" test="contains-token(@epub:type, &quot;label&quot;)">`label` (span.label) carries epub:type `label`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.ordinal.attribute.epub-type">
    <rule context="h:span[contains-token(@class, &quot;ordinal&quot;)]">
      <assert id="vocab.ordinal.attribute.epub-type" role="failure" properties="citation.vocab.ordinal.attribute.epub-type check.vocab.ordinal.attribute.epub-type" test="contains-token(@epub:type, &quot;ordinal&quot;)">`ordinal` (span.ordinal) carries epub:type `ordinal`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-proper.attribute.epub-type">
    <rule context="h:span[contains-token(@class, &quot;title&quot;)]">
      <assert id="vocab.title-proper.attribute.epub-type" role="failure" properties="citation.vocab.title-proper.attribute.epub-type check.vocab.title-proper.attribute.epub-type" test="contains-token(@epub:type, &quot;title&quot;)">`title-proper` (span.title) carries epub:type `title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.subtitle.attribute.epub-type">
    <rule context="h:p[contains-token(@class, &quot;subtitle&quot;)]">
      <assert id="vocab.subtitle.attribute.epub-type" role="failure" properties="citation.vocab.subtitle.attribute.epub-type check.vocab.subtitle.attribute.epub-type" test="contains-token(@epub:type, &quot;subtitle&quot;)">`subtitle` (p.subtitle) carries epub:type `subtitle`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.subtitle.attribute.role">
    <rule context="h:p[contains-token(@class, &quot;subtitle&quot;)]">
      <assert id="vocab.subtitle.attribute.role" role="failure" properties="citation.vocab.subtitle.attribute.role check.vocab.subtitle.attribute.role" test="contains-token(@role, &quot;doc-subtitle&quot;)">`subtitle` (p.subtitle) carries role `doc-subtitle`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.authors.attribute.epub-type">
    <rule context="h:p[contains-token(@class, &quot;authors&quot;)]">
      <assert id="vocab.authors.attribute.epub-type" role="failure" properties="citation.vocab.authors.attribute.epub-type check.vocab.authors.attribute.epub-type" test="contains-token(@epub:type, &quot;contributors&quot;)">`authors` (p.authors) carries epub:type `contributors`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.box.labelled">
    <rule context="h:aside[contains-token(@class, &quot;box&quot;)]">
      <assert id="vocab.box.labelled" role="warning" properties="citation.vocab.box.labelled check.vocab.box.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`box` (aside.box) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.box.heading">
    <rule context="h:aside[contains-token(@class, &quot;box&quot;)]">
      <assert id="vocab.box.heading" role="warning" properties="citation.vocab.box.heading check.vocab.box.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1] | *[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])][1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = (&quot;title&quot;)])">`box` (aside.box) opens with its heading, one of `box-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.footnote.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, &quot;footnote&quot;)]">
      <assert id="vocab.footnote.attribute.epub-type" role="failure" properties="citation.vocab.footnote.attribute.epub-type check.vocab.footnote.attribute.epub-type" test="contains-token(@epub:type, &quot;footnote&quot;)">`footnote` (aside.footnote) carries epub:type `footnote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.footnote.attribute.role">
    <rule context="h:aside[contains-token(@class, &quot;footnote&quot;)]">
      <assert id="vocab.footnote.attribute.role" role="failure" properties="citation.vocab.footnote.attribute.role check.vocab.footnote.attribute.role" test="contains-token(@role, &quot;doc-footnote&quot;)">`footnote` (aside.footnote) carries role `doc-footnote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.footnote.heading">
    <rule context="h:aside[contains-token(@class, &quot;footnote&quot;)]">
      <assert id="vocab.footnote.heading" role="failure" properties="citation.vocab.footnote.heading check.vocab.footnote.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`footnote` (aside.footnote) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.note.backlink">
    <rule context="h:aside[contains-token(@class, &quot;footnote&quot;)]">
      <assert id="note.backlink" role="failure" properties="citation.note.backlink" test="exists((.//h:a)[1][contains-token(@role, &quot;doc-backlink&quot;)])">A note's first link is a backlink to its reference.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.figure.required">
    <rule context="h:figure[contains-token(@class, &quot;figure&quot;)]">
      <assert id="vocab.figure.required" role="failure" properties="citation.vocab.figure.required check.vocab.figure.required" test="exists(.//*[self::h:figcaption[contains-token(@class, &quot;caption&quot;)]])">`figure` (figure.figure) holds `figure-caption`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.fig.figure.structure">
    <rule context="h:figure[contains-token(@class, &quot;figure&quot;)]">
      <assert id="fig.figure.structure" role="failure" properties="citation.fig.figure.structure" test="count(.//h:img) = 1 and exists(h:figcaption) and empty(.//h:table)">A figure holds one image and a caption, and never a table.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.figure-credits.attribute.epub-type">
    <rule context="h:p[contains-token(@class, &quot;credits&quot;)][ancestor::h:figure[contains-token(@class, &quot;figure&quot;)]]">
      <assert id="vocab.figure-credits.attribute.epub-type" role="failure" properties="citation.vocab.figure-credits.attribute.epub-type check.vocab.figure-credits.attribute.epub-type" test="contains-token(@epub:type, &quot;credits&quot;)">`figure-credits` (figure.figure p.credits) carries epub:type `credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.figure-credits.attribute.role">
    <rule context="h:p[contains-token(@class, &quot;credits&quot;)][ancestor::h:figure[contains-token(@class, &quot;figure&quot;)]]">
      <assert id="vocab.figure-credits.attribute.role" role="failure" properties="citation.vocab.figure-credits.attribute.role check.vocab.figure-credits.attribute.role" test="contains-token(@role, &quot;doc-credits&quot;)">`figure-credits` (figure.figure p.credits) carries role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table-figure.required">
    <rule context="h:figure[contains-token(@class, &quot;table&quot;)]">
      <assert id="vocab.table-figure.required" role="failure" properties="citation.vocab.table-figure.required check.vocab.table-figure.required" test="exists(.//*[self::h:figcaption[contains-token(@class, &quot;caption&quot;)]])">`table-figure` (figure.table) holds `table-caption`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.caption">
    <rule context="h:figure[contains-token(@class, &quot;table&quot;)]">
      <assert id="table.caption" role="warning" properties="citation.table.caption" test="exists(h:figcaption/h:p[1][h:span[contains-token(@class, &quot;label&quot;)] and h:span[contains-token(@class, &quot;ordinal&quot;)]])">A table figure's caption carries its label and its ordinal, each in its span, in its first paragraph.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.wrapper">
    <rule context="h:div[contains-token(@class, &quot;table&quot;)][ancestor::h:figure[contains-token(@class, &quot;table&quot;)]]">
      <assert id="table.wrapper" role="warning" properties="citation.table.wrapper" test="@tabindex = &quot;0&quot; and exists(h:table)">The table wrapper is focusable (tabindex 0) and holds the table.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table.attribute.role">
    <rule context="h:table">
      <assert id="vocab.table.attribute.role" role="failure" properties="citation.vocab.table.attribute.role check.vocab.table.attribute.role" test="contains-token(@role, &quot;table&quot;)">`table` (table) carries role `table`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.header-cell.attribute.scope">
    <rule context="h:th">
      <assert id="vocab.header-cell.attribute.scope" role="failure" properties="citation.vocab.header-cell.attribute.scope check.vocab.header-cell.attribute.scope" test="@scope = (&quot;col&quot;, &quot;row&quot;, &quot;colgroup&quot;, &quot;rowgroup&quot;)">`header-cell` (th) carries scope with one of col, row, colgroup, rowgroup.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.language.attribute.lang">
    <rule context="h:span[contains-token(@class, &quot;lang&quot;)]">
      <assert id="vocab.language.attribute.lang" role="failure" properties="citation.vocab.language.attribute.lang check.vocab.language.attribute.lang" test="matches(@lang, &quot;^(?:[A-Za-z]{2,3}(-[A-Za-z0-9]{1,8})*)$&quot;)">`language` (span.lang) carries lang with a value of the set `language`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.note.ref.role">
    <rule context="h:span[contains-token(@class, &quot;note-reference&quot;)]">
      <assert id="note.ref.role" role="failure" properties="citation.note.ref.role" test="exists(h:a[contains-token(@role, &quot;doc-noteref&quot;)][contains(@href, &quot;#&quot;)])">A note reference holds a link with role doc-noteref to its note.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.anchor.attribute.id">
    <rule context="h:span[contains-token(@class, &quot;anchor&quot;)]">
      <assert id="vocab.anchor.attribute.id" role="warning" properties="citation.vocab.anchor.attribute.id check.vocab.anchor.attribute.id" test="exists(@id)">`anchor` (span.anchor) carries id.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.link.anchor.empty">
    <rule context="h:span[contains-token(@class, &quot;anchor&quot;)]">
      <assert id="link.anchor.empty" role="warning" properties="citation.link.anchor.empty" test="empty(node())">An anchor is a point, so it holds no content.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pagebreak.attribute.epub-type">
    <rule context="h:span[contains-token(@class, &quot;pagebreak&quot;)]">
      <assert id="vocab.pagebreak.attribute.epub-type" role="warning" properties="citation.vocab.pagebreak.attribute.epub-type check.vocab.pagebreak.attribute.epub-type" test="contains-token(@epub:type, &quot;pagebreak&quot;)">`pagebreak` (span.pagebreak) carries epub:type `pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pagebreak.attribute.role">
    <rule context="h:span[contains-token(@class, &quot;pagebreak&quot;)]">
      <assert id="vocab.pagebreak.attribute.role" role="warning" properties="citation.vocab.pagebreak.attribute.role check.vocab.pagebreak.attribute.role" test="contains-token(@role, &quot;doc-pagebreak&quot;)">`pagebreak` (span.pagebreak) carries role `doc-pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pagebreak.labelled">
    <rule context="h:span[contains-token(@class, &quot;pagebreak&quot;)]">
      <assert id="vocab.pagebreak.labelled" role="warning" properties="citation.vocab.pagebreak.labelled check.vocab.pagebreak.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`pagebreak` (span.pagebreak) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.heading.sequence">
    <rule context="h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6">
      <assert id="struct.heading.sequence" role="failure" properties="citation.struct.heading.sequence" test="xs:integer(substring(local-name(), 2)) = count(ancestor::h:section | ancestor::h:aside | ancestor::h:nav) and (exists(parent::h:header) or empty(preceding-sibling::*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])]))">A heading's level is the depth of its enclosing sections, and it comes first in its section or its header.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.heading.one-per-section">
    <rule context="h:section | h:aside | h:nav">
      <assert id="struct.heading.one-per-section" role="warning" properties="citation.struct.heading.one-per-section" test="count((h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6 | h:header/(h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6))) le 1 and (empty(h:header) or count(h:header/*) gt 1)">A section has at most one heading, and a header only when its head has more than one element.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.aside.label-unique">
    <rule context="h:aside[@aria-label]">
      <assert id="struct.aside.label-unique" role="warning" properties="citation.struct.aside.label-unique" test="let $l := @aria-label return count(//h:aside[@aria-label = $l]) = 1">Boxed-matter labels are unique within the document.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.lang.document">
    <rule context="/h:html">
      <assert id="struct.lang.document" role="failure" properties="citation.struct.lang.document" test="exists(@lang) and @lang = @xml:lang">The document declares its language in lang and xml:lang, equal.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.lang.spans">
    <rule context="h:body//h:*[@lang or @xml:lang]">
      <assert id="struct.lang.spans" role="warning" properties="citation.struct.lang.spans" test="exists(@lang) and @lang = @xml:lang">A change of language carries lang and xml:lang, equal, on whichever element states it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.spans.nesting">
    <rule context="h:body//h:*">
      <let name="classes" value="(&quot;authors&quot;, &quot;equation-inline&quot;, &quot;small-caps&quot;, &quot;url&quot;, &quot;note-reference&quot;)"/>
      <let name="elements" value="(&quot;i&quot;, &quot;b&quot;, &quot;sup&quot;, &quot;sub&quot;, &quot;cite&quot;)"/>
      <assert id="struct.spans.nesting" role="warning" properties="citation.struct.spans.nesting" test="not(self::h:*[local-name() = $elements] or self::h:span[tokenize(@class) = $classes]) or empty(.//h:*[local-name() = $elements] | .//h:span[tokenize(@class) = $classes])">Character styles do not nest: an element that carries one holds no other, so each run maps to one character style.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.attributes.prohibited">
    <rule context="h:body//*">
      <assert id="struct.attributes.prohibited" role="failure" properties="citation.struct.attributes.prohibited" test="empty(@style) and empty(@title) and not(self::h:style)">No style element or attribute and no title attribute in the body.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.whitespace-paragraph">
    <rule context="h:p | h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6">
      <assert id="struct.whitespace-paragraph" role="warning" properties="citation.struct.whitespace-paragraph" test="normalize-space(.) != &quot;&quot; or exists(.//h:img | .//math:math)">No paragraph or heading is only whitespace.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.fig.img.alt">
    <rule context="h:img">
      <assert id="fig.img.alt" role="failure" properties="citation.fig.img.alt" test="exists(@alt) and (normalize-space(@alt) != &quot;&quot; or @role = &quot;presentation&quot;) and empty(@title) and empty(@aria-label)">Every image has alt; an empty alt only with role presentation; no title or aria-label.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.link.cross-reference.target">
    <rule context="h:a[starts-with(@href, &quot;#&quot;)]">
      <assert id="link.cross-reference.target" role="warning" properties="citation.link.cross-reference.target" test="let $t := substring(@href, 2) return empty(//*[@id = $t][self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">A cross-reference points at the container, not at the heading inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.semantics.prohibited">
    <rule context="*[@role or @epub:type]">
      <let name="roles" value="map { &quot;section&quot;: (&quot;doc-tip&quot;, &quot;doc-noteref&quot;, &quot;doc-backlink&quot;, &quot;doc-pagebreak&quot;), &quot;aside&quot;: (&quot;doc-notice&quot;, &quot;complementary&quot;), &quot;li&quot;: (&quot;doc-endnote&quot;) }"/>
      <let name="types" value="map { &quot;section&quot;: (&quot;noteref&quot;, &quot;pagebreak&quot;), &quot;aside&quot;: (&quot;noteref&quot;, &quot;pagebreak&quot;) }"/>
      <assert id="struct.semantics.prohibited" role="warning" properties="citation.struct.semantics.prohibited" test="let $r := $roles(local-name()), $t := $types(local-name()) return empty(tokenize(@role)[. = $r]) and empty(tokenize(@epub:type)[. = $t])">No element carries a role or epub:type the profile prohibits on it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.heading.format">
    <rule context="h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6">
      <assert id="struct.heading.format" role="warning" properties="citation.struct.heading.format" test="(empty(.//text()[normalize-space()]) or exists(.//text()[normalize-space()][empty(ancestor::*[self::h:i or self::h:b or self::h:em or self::h:strong])])) and (exists(following-sibling::*[not(self::h:span[contains-token(@class, &quot;pagebreak&quot;)])]) or exists(parent::h:header/following-sibling::*) or exists(ancestor::h:section[1][tokenize(@epub:type) = &quot;halftitlepage&quot;]))">A heading is not wholly italic or bold by inline markup, and has content after it; the heading of a half-title page, which is all that page holds, need have none.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.heading.as-paragraph">
    <rule context="h:p">
      <let name="classes" value="(&quot;title&quot;, &quot;head-a&quot;, &quot;head-b&quot;, &quot;head-c&quot;, &quot;head-d&quot;)"/>
      <let name="titled" value="(&quot;poetry&quot;, &quot;dialogue&quot;)"/>
      <assert id="struct.heading.as-paragraph" role="failure" properties="citation.struct.heading.as-paragraph" test="empty(tokenize(@class)[. = $classes]) or (@role = &quot;heading&quot; and exists(@aria-level)) or (tokenize(@class) = &quot;title&quot; and exists(parent::h:div[tokenize(@class) = $titled]))">A paragraph does not carry a heading's class unless it stands as a heading deeper than six (role heading, aria-level) or is the title of a poem or a dialogue.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.list.as-divs">
    <rule context="h:p">
      <let name="markers" value="(&quot;^[•◦▪▫‣⁃·*–—\-]\s&quot;, &quot;^\(?[0-9]+[.)]\s&quot;, &quot;^\(?[a-zA-Z][.)]\s&quot;)"/>
      <assert id="struct.list.as-divs" role="failure" properties="citation.struct.list.as-divs" test="exists(ancestor::h:li) or not((some $m in $markers satisfies matches(normalize-space(.), $m)) and (some $m in $markers satisfies matches(normalize-space(following-sibling::*[1][self::h:p]), $m)) and not(some $m in $markers satisfies matches(normalize-space(preceding-sibling::*[1][self::h:p]), $m)))">A run of paragraphs that open with a number or a bullet is a list, not paragraphs.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.title.matches">
    <rule context="/h:html">
      <let name="fixed" value="map { &quot;cover&quot;: &quot;Cover&quot;, &quot;title-page&quot;: &quot;Title page&quot;, &quot;copyright&quot;: &quot;Copyright&quot;, &quot;dedication&quot;: &quot;Dedication&quot; }"/>
      <assert id="struct.title.matches" role="failure" properties="citation.struct.title.matches" test="let $t := lower-case(replace(string(h:head/h:title), &quot;[^\p{L}\p{N}]&quot;, &quot;&quot;)), $h := (h:body//(h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6))[1], $s := (h:body/(h:section | h:nav | h:aside))[1], $f := for $c in tokenize($s/@class) return $fixed($c) return (empty($h) and empty($f)) or $t = lower-case(replace(string($h), &quot;[^\p{L}\p{N}]&quot;, &quot;&quot;)) or (some $x in $f satisfies $t = lower-case(replace($x, &quot;[^\p{L}\p{N}]&quot;, &quot;&quot;)))">The document's title is its first heading, or the profile's fixed text for its first section, compared on letters and digits.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.frontmatter.order">
    <rule context="h:section">
      <let name="body" value="(&quot;part&quot;, &quot;chapter&quot;, &quot;bodymatter&quot;)"/>
      <let name="copyright" value="&quot;front&quot;"/>
      <let name="copyright-page" value="&quot;copyright&quot;"/>
      <let name="order" value="(&quot;series-page&quot;, &quot;title-page&quot;, &quot;dedication&quot;)"/>
      <assert id="struct.frontmatter.order" role="warning" properties="citation.struct.frontmatter.order" test="let $c := tokenize(@class), $k := ($c[. = $order])[1] return (empty($k) or (let $i := index-of($order, $k)[1] return empty(preceding::h:section[tokenize(@class) = subsequence($order, $i + 1)]))) and (not($c = $copyright-page) or (if ($copyright = &quot;back&quot;) then empty(following::h:section[tokenize(@epub:type) = $body]) else empty(preceding::h:section[tokenize(@epub:type) = $body])))">The front matter is in the profile's order: the series page before the title page, the dedication after it, and the copyright page where the profile places it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.scripts">
    <rule context="*">
      <assert id="struct.scripts" role="warning" properties="citation.struct.scripts" test="not(self::h:script) and empty(@*[starts-with(local-name(), &quot;on&quot;)]) and empty((@href | @src)[matches(normalize-space(.), &quot;^javascript:&quot;, &quot;i&quot;)])">A static document has no script: no script element, no event handler attribute and no javascript: address.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.data-vs-layout">
    <rule context="h:table">
      <let name="classes" value="(&quot;table&quot;)"/>
      <assert id="table.data-vs-layout" role="failure" properties="citation.table.data-vs-layout" test="exists(ancestor::h:figure[tokenize(@class) = $classes]) or (if (@role = (&quot;presentation&quot;, &quot;none&quot;)) then empty(.//h:th | h:thead | h:caption) else exists(.//h:th))">A table outside the profile's table figures has header cells, or is marked role presentation and has none.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.rowgroups">
    <rule context="h:table">
      <assert id="table.rowgroups" role="warning" properties="citation.table.rowgroups" test="@role = (&quot;presentation&quot;, &quot;none&quot;) or empty(.//h:th) or (exists(h:tbody) and (exists(h:thead) or exists((h:tbody/h:tr)[1]/h:td)))">A data table's header row is in thead, its data rows in tbody.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.skip-link">
    <rule context="h:table">
      <let name="class" value="&quot;table-skip&quot;"/>
      <let name="text" value="&quot;Skip the table&quot;"/>
      <assert id="table.skip-link" role="warning" properties="citation.table.skip-link" test="@role = (&quot;presentation&quot;, &quot;none&quot;) or empty(.//h:th) or (let $b := (ancestor::h:figure[1], parent::h:div, .)[1], $a := $b/preceding-sibling::*[1][self::h:p][contains-token(@class, $class)]/h:a[normalize-space(.) = $text][starts-with(@href, &quot;#&quot;)] return exists($a) and exists($b/following-sibling::*[1][@id = substring($a[1]/@href, 2)]))">A skip link with the profile's text comes just before a data table and targets the element just after it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.summary">
    <rule context="h:table">
      <let name="header_rows" value="2"/>
      <assert id="table.summary" role="warning" properties="citation.table.summary" test="@role = (&quot;presentation&quot;, &quot;none&quot;) or not(exists(.//*[self::h:th or self::h:td][xs:integer((@colspan, 1)[1]) gt 1 or xs:integer((@rowspan, 1)[1]) gt 1]) or count(h:thead/h:tr) ge $header_rows) or exists(h:caption) or (let $f := ancestor::h:figure[1] return exists($f/@aria-details) and exists($f/following-sibling::*[1][self::h:details][@id = $f/@aria-details]))">A complex table (a spanned cell, or more header rows than the profile allows) carries a caption, or its figure a long description.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.note.body.structure">
    <rule context="*[tokenize(@epub:type) = (&quot;footnote&quot;, &quot;endnote&quot;) or tokenize(@role) = (&quot;doc-footnote&quot;, &quot;doc-endnote&quot;)]">
      <let name="list" value="&quot;list&quot;"/>
      <let name="note" value="&quot;endnote&quot;"/>
      <let name="paragraph" value="&quot;text&quot;"/>
      <assert id="note.body.structure" role="failure" properties="citation.note.body.structure" test="if (tokenize(@epub:type) = &quot;footnote&quot; or tokenize(@role) = &quot;doc-footnote&quot;) then exists(self::h:aside) else (exists(self::h:li[contains-token(@class, $note)]) and exists(parent::h:ol[contains-token(@class, $list)][parent::h:section]) and exists(h:p) and (every $c in * satisfies exists($c[self::h:p][contains-token(@class, $paragraph)])))">A footnote is an aside; an endnote is an item of the profile's ordered list in its section, holding paragraphs of the note class.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.index.structure">
    <rule context="h:li[tokenize(@epub:type) = &quot;index-entry&quot;] | h:section[tokenize(@epub:type) = &quot;index-group&quot;]">
      <let name="entries" value="(&quot;entry&quot;)"/>
      <let name="list" value="&quot;list&quot;"/>
      <assert id="index.structure" role="failure" properties="citation.index.structure" test="if (self::h:section) then (every $c in * satisfies exists($c[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:ul[contains-token(@class, $list)] or self::h:span[contains-token(@class, &quot;pagebreak&quot;)]])) else (exists(parent::h:ul[contains-token(@class, $list)]) and tokenize(@class) = $entries)">Index entries are nested lists, each entry carrying the profile's class for its level; a letter group holds its heading and its list only.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.index.links">
    <rule context="h:a[ancestor::h:section[tokenize(@epub:type) = &quot;index&quot; or tokenize(@role) = &quot;doc-index&quot;]]">
      <assert id="index.links" role="failure" properties="citation.index.links" test="exists(@href) and empty(@role)">An index locator is a link with no role.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.link.external.wrapped">
    <rule context="h:a[matches(@href, &quot;^https?://&quot;, &quot;i&quot;)]">
      <let name="blocked" value="()"/>
      <let name="class" value="&quot;url&quot;"/>
      <assert id="link.external.wrapped" role="warning" properties="citation.link.external.wrapped" test="let $t := normalize-space(.) return (not(matches($t, &quot;^(https?://|www\.)&quot;, &quot;i&quot;)) or exists(h:span[contains-token(@class, $class)][normalize-space(.) = $t])) and not(some $h in $blocked satisfies matches(@href, concat(&quot;^https?://([^/]*\.)?&quot;, replace($h, &quot;\.&quot;, &quot;\\.&quot;), &quot;([/:?#]|$)&quot;), &quot;i&quot;))">An external link whose text is an address wraps it in the profile's class, so a long address can break, and no link goes to a host the profile blocks.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.link.adjacent">
    <rule context="h:a[@href]">
      <assert id="link.adjacent" role="warning" properties="citation.link.adjacent" test="empty(following-sibling::node()[not(self::text()[normalize-space() = &quot;&quot;])][1][self::h:a[@href]])">Two links are not adjacent without text between them.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.fig.details.no-table">
    <rule context="h:details">
      <assert id="fig.details.no-table" role="warning" properties="citation.fig.details.no-table" test="empty(.//h:table[not(@role = (&quot;presentation&quot;, &quot;none&quot;))])">A long description holds no data table; a table belongs in the body.</assert>
    </rule>
  </pattern>
  <properties>
    <property id="citation.vocab.cover.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.cover.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.cover.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.cover.required" role="check">struct.grammar</property>
    <property id="citation.vocab.cover.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.cover.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.cover-image.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.cover-image.attribute.epub-type" role="check">cover.document</property>
    <property id="citation.vocab.cover-image.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.cover-image.attribute.role" role="check">cover.document</property>
    <property id="citation.vocab.title-page.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.title-page.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.title-page.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.title-page.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.title-page.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over)</property>
    <property id="check.vocab.title-page.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.copyright.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.copyright.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.copyright.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.copyright.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.copyright.allowed" role="citation">Book Production Schema vocabulary (structure.allowed); DAISY Knowledge Base navigation/pagebreaks (a page marker stands where its page begins, in any section)</property>
    <property id="check.vocab.copyright.allowed" role="check">struct.grammar</property>
    <property id="citation.vocab.copyright.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over)</property>
    <property id="check.vocab.copyright.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.toc.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.toc.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.toc.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.toc.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.toc.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.toc.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.toc.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.toc.required" role="check">struct.grammar</property>
    <property id="citation.vocab.toc.allowed" role="citation">Book Production Schema vocabulary (structure.allowed); DAISY Knowledge Base navigation/pagebreaks (a page marker stands where its page begins, in any section)</property>
    <property id="check.vocab.toc.allowed" role="check">struct.grammar</property>
    <property id="citation.vocab.toc.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over)</property>
    <property id="check.vocab.toc.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.introduction.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.introduction.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.introduction.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.introduction.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.introduction.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.introduction.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.introduction.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over)</property>
    <property id="check.vocab.introduction.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.chapter.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.chapter.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.chapter.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.chapter.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.chapter.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over)</property>
    <property id="check.vocab.chapter.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.bibliography.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.bibliography.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.bibliography.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.bibliography.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.bibliography.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.bibliography.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.bibliography.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over)</property>
    <property id="check.vocab.bibliography.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.bibliography-entry.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.bibliography-entry.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.about-the-author.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.about-the-author.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.about-the-author.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.about-the-author.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.about-the-author.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over)</property>
    <property id="check.vocab.about-the-author.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.section.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.section.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.section.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over)</property>
    <property id="check.vocab.section.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.number.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.number.required" role="check">struct.grammar</property>
    <property id="citation.vocab.label.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.label.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.ordinal.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.ordinal.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.title-proper.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.title-proper.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.subtitle.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.subtitle.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.subtitle.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.subtitle.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.authors.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.authors.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.box.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.box.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.box.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over)</property>
    <property id="check.vocab.box.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.footnote.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.footnote.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.footnote.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.footnote.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.footnote.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.footnote.heading" role="check">struct.heading.sequence</property>
    <property id="citation.note.backlink" role="citation">DPUB-ARIA 1.1 doc-backlink; DAISY Knowledge Base html/notes</property>
    <property id="citation.vocab.figure.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.figure.required" role="check">struct.grammar</property>
    <property id="citation.fig.figure.structure" role="citation">DAISY Knowledge Base html/figures; HTML figure element</property>
    <property id="citation.vocab.figure-credits.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.figure-credits.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.figure-credits.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.figure-credits.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.table-figure.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.table-figure.required" role="check">struct.grammar</property>
    <property id="citation.table.caption" role="citation">EPUB Structural Semantics Vocabulary lot; DAISY Knowledge Base navigation/toc</property>
    <property id="citation.table.wrapper" role="citation">DAISY Knowledge Base html/tables; WCAG 2.2 2.1.1</property>
    <property id="citation.vocab.table.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.table.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.header-cell.attribute.scope" role="citation">WCAG 2.2 1.3.1; DAISY Knowledge Base html/tables</property>
    <property id="check.vocab.header-cell.attribute.scope" role="check">table.th.scope</property>
    <property id="citation.vocab.language.attribute.lang" role="citation">BCP 47; WCAG 2.2 3.1.2; EPUB 3.3 Content Documents §2.4.3</property>
    <property id="check.vocab.language.attribute.lang" role="check">struct.semantics.required</property>
    <property id="citation.note.ref.role" role="citation">DPUB-ARIA 1.1 doc-noteref; DAISY Knowledge Base html/notes</property>
    <property id="citation.vocab.anchor.attribute.id" role="citation">Book Production Schema vocabulary (attributes)</property>
    <property id="check.vocab.anchor.attribute.id" role="check">struct.semantics.required</property>
    <property id="citation.link.anchor.empty" role="citation">HTML (the id attribute, a fragment's target); Book Production Schema vocabulary §1 (lossless round trip: a bookmark and a hyperlink destination are points)</property>
    <property id="citation.vocab.pagebreak.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.pagebreak.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pagebreak.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.pagebreak.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pagebreak.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.pagebreak.labelled" role="check">struct.section.labelled</property>
    <property id="citation.struct.heading.sequence" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="citation.struct.heading.one-per-section" role="citation">DAISY Knowledge Base html/headings, html/sections</property>
    <property id="citation.struct.aside.label-unique" role="citation">WCAG 2.2 2.4.6; DAISY Knowledge Base html/asides</property>
    <property id="citation.struct.lang.document" role="citation">EPUB 3.3 Content Documents §2.4.3; WCAG 2.2 3.1.1</property>
    <property id="citation.struct.lang.spans" role="citation">WCAG 2.2 3.1.2; DAISY Knowledge Base html/lang</property>
    <property id="citation.struct.spans.nesting" role="citation">Book Production Schema vocabulary §1 (lossless round trip to character styles)</property>
    <property id="citation.struct.attributes.prohibited" role="citation">DAISY Knowledge Base css; WCAG 2.2 1.3.1</property>
    <property id="citation.struct.whitespace-paragraph" role="citation">DAISY Knowledge Base html/paragraphs</property>
    <property id="citation.fig.img.alt" role="citation">WCAG 2.2 1.1.1; DAISY Knowledge Base html/images</property>
    <property id="citation.link.cross-reference.target" role="citation">DAISY Knowledge Base html/links</property>
    <property id="citation.struct.semantics.prohibited" role="citation">ARIA in HTML (W3C Recommendation), allowed roles per element (no doc-tip on a section, no doc-notice on an aside, no implicit role restated); DPUB-ARIA 1.1 (doc-endnote deprecated); EPUB 3 Structural Semantics Vocabulary 1.1 (noteref, pagebreak); DAISY Knowledge Base html/roles</property>
    <property id="citation.struct.heading.format" role="citation">WCAG 2.2 1.3.1 (presentation is not structure); DAISY Knowledge Base html/headings; EPUB 3 Structural Semantics Vocabulary 1.1 (halftitlepage)</property>
    <property id="citation.struct.heading.as-paragraph" role="citation">WCAG 2.2 1.3.1; DAISY Knowledge Base html/headings</property>
    <property id="citation.struct.list.as-divs" role="citation">WCAG 2.2 1.3.1; DAISY Knowledge Base html/lists</property>
    <property id="citation.struct.title.matches" role="citation">WCAG 2.2 2.4.2 (page titled); DAISY Knowledge Base html/title</property>
    <property id="citation.struct.frontmatter.order" role="citation">DAISY Knowledge Base html/sections; house practice as a profile parameter</property>
    <property id="citation.struct.scripts" role="citation">EPUB 3.3 Content Documents §4 (scripting); DAISY Knowledge Base script</property>
    <property id="citation.table.data-vs-layout" role="citation">WCAG 2.2 1.3.1; DAISY Knowledge Base html/tables</property>
    <property id="citation.table.rowgroups" role="citation">DAISY Knowledge Base html/tables; WAI-ARIA 1.2 rowgroup</property>
    <property id="citation.table.skip-link" role="citation">DAISY Knowledge Base html/tables (skip links); WCAG 2.2 2.4.1 (bypass blocks)</property>
    <property id="citation.table.summary" role="citation">DAISY Knowledge Base html/tables (summaries); WCAG 2.2 1.3.1</property>
    <property id="citation.note.body.structure" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1 (footnote, endnote, endnotes); DPUB-ARIA 1.1 (doc-footnote, doc-endnotes); DAISY Knowledge Base html/notes</property>
    <property id="citation.index.structure" role="citation">DPUB-ARIA 1.1 doc-index; EPUB Indexes 1.0 (index-group, index-entry); DAISY Knowledge Base html/indexes</property>
    <property id="citation.index.links" role="citation">DAISY Knowledge Base html/indexes; DPUB-ARIA 1.1 doc-index</property>
    <property id="citation.link.external.wrapped" role="citation">WCAG 2.2 2.4.4; DAISY Knowledge Base html/links; house practice (blocked hosts) as a profile parameter</property>
    <property id="citation.link.adjacent" role="citation">WCAG 2.2 2.5.8 (target size, minimum)</property>
    <property id="citation.fig.details.no-table" role="citation">DAISY Knowledge Base html/tables, html/images (extended descriptions)</property>
  </properties>
</schema>
