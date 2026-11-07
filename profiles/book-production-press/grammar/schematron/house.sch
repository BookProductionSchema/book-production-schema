<?xml version="1.0" encoding="UTF-8"?>
<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->
<schema xmlns="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt3">
  <title>book-production-press 0.2.0</title>
  <ns prefix="h" uri="http://www.w3.org/1999/xhtml"/>
  <ns prefix="epub" uri="http://www.idpf.org/2007/ops"/>
  <ns prefix="bps" uri="https://bookproductionschema.org/ns"/>
  <ns prefix="math" uri="http://www.w3.org/1998/Math/MathML"/>
  <ns prefix="xs" uri="http://www.w3.org/2001/XMLSchema"/>
  <pattern id="pattern.vocab.subtitle.attribute.epub-type">
    <rule context="h:p[contains-token(@class, 'subtitle')]">
      <assert id="vocab.subtitle.attribute.epub-type" role="failure" properties="citation.vocab.subtitle.attribute.epub-type check.vocab.subtitle.attribute.epub-type" test="contains-token(@epub:type, 'subtitle')">`subtitle` (p.subtitle) carries epub:type `subtitle`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.subtitle.attribute.role">
    <rule context="h:p[contains-token(@class, 'subtitle')]">
      <assert id="vocab.subtitle.attribute.role" role="failure" properties="citation.vocab.subtitle.attribute.role check.vocab.subtitle.attribute.role" test="contains-token(@role, 'doc-subtitle')">`subtitle` (p.subtitle) carries role `doc-subtitle`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.authors.attribute.epub-type">
    <rule context="h:p[contains-token(@class, 'authors')]">
      <assert id="vocab.authors.attribute.epub-type" role="failure" properties="citation.vocab.authors.attribute.epub-type check.vocab.authors.attribute.epub-type" test="contains-token(@epub:type, 'contributors')">`authors` (p.authors) carries epub:type `contributors`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.label.attribute.epub-type">
    <rule context="h:span[contains-token(@class, 'label')]">
      <assert id="vocab.label.attribute.epub-type" role="failure" properties="citation.vocab.label.attribute.epub-type check.vocab.label.attribute.epub-type" test="contains-token(@epub:type, 'label')">`label` (span.label) carries epub:type `label`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.ordinal.attribute.epub-type">
    <rule context="h:span[contains-token(@class, 'ordinal')]">
      <assert id="vocab.ordinal.attribute.epub-type" role="failure" properties="citation.vocab.ordinal.attribute.epub-type check.vocab.ordinal.attribute.epub-type" test="contains-token(@epub:type, 'ordinal')">`ordinal` (span.ordinal) carries epub:type `ordinal`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.number.required">
    <rule context="h:span[contains-token(@class, 'number')]">
      <assert id="vocab.number.required" role="failure" properties="citation.vocab.number.required check.vocab.number.required" test="exists(.//*[self::h:span[contains-token(@class, 'ordinal')]])">`number` (span.number) holds `ordinal`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-proper.attribute.epub-type">
    <rule context="h:span[contains-token(@class, 'title')]">
      <assert id="vocab.title-proper.attribute.epub-type" role="failure" properties="citation.vocab.title-proper.attribute.epub-type check.vocab.title-proper.attribute.epub-type" test="contains-token(@epub:type, 'title')">`title-proper` (span.title) carries epub:type `title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pagebreak.attribute.epub-type">
    <rule context="h:span[contains-token(@class, 'pagebreak')]">
      <assert id="vocab.pagebreak.attribute.epub-type" role="warning" properties="citation.vocab.pagebreak.attribute.epub-type check.vocab.pagebreak.attribute.epub-type" test="contains-token(@epub:type, 'pagebreak')">`pagebreak` (span.pagebreak) carries epub:type `pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pagebreak.attribute.role">
    <rule context="h:span[contains-token(@class, 'pagebreak')]">
      <assert id="vocab.pagebreak.attribute.role" role="warning" properties="citation.vocab.pagebreak.attribute.role check.vocab.pagebreak.attribute.role" test="contains-token(@role, 'doc-pagebreak')">`pagebreak` (span.pagebreak) carries role `doc-pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pagebreak.labelled">
    <rule context="h:span[contains-token(@class, 'pagebreak')]">
      <assert id="vocab.pagebreak.labelled" role="warning" properties="citation.vocab.pagebreak.labelled check.vocab.pagebreak.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`pagebreak` (span.pagebreak) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover.labelled">
    <rule context="h:section[contains-token(@class, 'cover')]">
      <assert id="vocab.cover.labelled" role="failure" properties="citation.vocab.cover.labelled check.vocab.cover.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`cover` (section.cover) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover.required">
    <rule context="h:section[contains-token(@class, 'cover')]">
      <assert id="vocab.cover.required" role="failure" properties="citation.vocab.cover.required check.vocab.cover.required" test="exists(.//*[self::h:img[contains-token(@class, 'cover')]])">`cover` (section.cover) holds `cover-image`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover.heading">
    <rule context="h:section[contains-token(@class, 'cover')]">
      <assert id="vocab.cover.heading" role="failure" properties="citation.vocab.cover.heading check.vocab.cover.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`cover` (section.cover) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover-image.attribute.epub-type">
    <rule context="h:img[contains-token(@class, 'cover')]">
      <assert id="vocab.cover-image.attribute.epub-type" role="failure" properties="citation.vocab.cover-image.attribute.epub-type check.vocab.cover-image.attribute.epub-type" test="contains-token(@epub:type, 'cover')">`cover-image` (img.cover) carries epub:type `cover`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover-image.attribute.role">
    <rule context="h:img[contains-token(@class, 'cover')]">
      <assert id="vocab.cover-image.attribute.role" role="failure" properties="citation.vocab.cover-image.attribute.role check.vocab.cover-image.attribute.role" test="contains-token(@role, 'doc-cover')">`cover-image` (img.cover) carries role `doc-cover`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.half-title.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'half-title')]">
      <assert id="vocab.half-title.attribute.epub-type" role="failure" properties="citation.vocab.half-title.attribute.epub-type check.vocab.half-title.attribute.epub-type" test="contains-token(@epub:type, 'halftitlepage')">`half-title` (section.half-title) carries epub:type `halftitlepage`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.half-title.labelled">
    <rule context="h:section[contains-token(@class, 'half-title')]">
      <assert id="vocab.half-title.labelled" role="failure" properties="citation.vocab.half-title.labelled check.vocab.half-title.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`half-title` (section.half-title) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.half-title.heading">
    <rule context="h:section[contains-token(@class, 'half-title')]">
      <assert id="vocab.half-title.heading" role="failure" properties="citation.vocab.half-title.heading check.vocab.half-title.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`half-title` (section.half-title) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.series-page.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'series-page')]">
      <assert id="vocab.series-page.attribute.epub-type" role="failure" properties="citation.vocab.series-page.attribute.epub-type check.vocab.series-page.attribute.epub-type" test="contains-token(@epub:type, 'seriespage')">`series-page` (section.series-page) carries epub:type `seriespage`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.series-page.labelled">
    <rule context="h:section[contains-token(@class, 'series-page')]">
      <assert id="vocab.series-page.labelled" role="failure" properties="citation.vocab.series-page.labelled check.vocab.series-page.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`series-page` (section.series-page) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.series-page.heading">
    <rule context="h:section[contains-token(@class, 'series-page')]">
      <assert id="vocab.series-page.heading" role="failure" properties="citation.vocab.series-page.heading check.vocab.series-page.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`series-page` (section.series-page) opens with its heading, one of `series-page-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-page.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'title-page')]">
      <assert id="vocab.title-page.attribute.epub-type" role="failure" properties="citation.vocab.title-page.attribute.epub-type check.vocab.title-page.attribute.epub-type" test="contains-token(@epub:type, 'titlepage')">`title-page` (section.title-page) carries epub:type `titlepage`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-page.labelled">
    <rule context="h:section[contains-token(@class, 'title-page')]">
      <assert id="vocab.title-page.labelled" role="failure" properties="citation.vocab.title-page.labelled check.vocab.title-page.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`title-page` (section.title-page) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-page.heading">
    <rule context="h:section[contains-token(@class, 'title-page')]">
      <assert id="vocab.title-page.heading" role="failure" properties="citation.vocab.title-page.heading check.vocab.title-page.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`title-page` (section.title-page) opens with its heading, one of `title-page-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'copyright')]">
      <assert id="vocab.copyright.attribute.epub-type" role="failure" properties="citation.vocab.copyright.attribute.epub-type check.vocab.copyright.attribute.epub-type" test="contains-token(@epub:type, 'copyright-page')">`copyright` (section.copyright) carries epub:type `copyright-page`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.labelled">
    <rule context="h:section[contains-token(@class, 'copyright')]">
      <assert id="vocab.copyright.labelled" role="failure" properties="citation.vocab.copyright.labelled check.vocab.copyright.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`copyright` (section.copyright) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.allowed">
    <rule context="h:section[contains-token(@class, 'copyright')]">
      <assert id="vocab.copyright.allowed" role="failure" properties="citation.vocab.copyright.allowed check.vocab.copyright.allowed" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6] or $c[self::h:p[contains-token(@class, 'text')] or self::h:p[contains-token(@class, 'head')] or self::h:p[contains-token(@class, 'break')] or self::h:section[contains-token(@class, 'notice')] or self::h:section[contains-token(@class, 'cip')] or self::h:section[contains-token(@class, 'colophon')] or self::h:div[contains-token(@class, 'columns')] or self::h:span[contains-token(@class, 'pagebreak')]])">`copyright` (section.copyright) holds only `copyright-text` or `copyright-head` or `copyright-break` or `notice` or `cip` or `colophon` or `columns` or `pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.heading">
    <rule context="h:section[contains-token(@class, 'copyright')]">
      <assert id="vocab.copyright.heading" role="failure" properties="citation.vocab.copyright.heading check.vocab.copyright.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`copyright` (section.copyright) opens with its heading, one of `copyright-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'notice')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.notice.attribute.epub-type" role="failure" properties="citation.vocab.notice.attribute.epub-type check.vocab.notice.attribute.epub-type" test="contains-token(@epub:type, 'notice')">`notice` (section.copyright section.notice) carries epub:type `notice`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice.attribute.role">
    <rule context="h:section[contains-token(@class, 'notice')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.notice.attribute.role" role="failure" properties="citation.vocab.notice.attribute.role check.vocab.notice.attribute.role" test="contains-token(@role, 'doc-notice')">`notice` (section.copyright section.notice) carries role `doc-notice`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice.labelled">
    <rule context="h:section[contains-token(@class, 'notice')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.notice.labelled" role="failure" properties="citation.vocab.notice.labelled check.vocab.notice.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`notice` (section.copyright section.notice) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice.heading">
    <rule context="h:section[contains-token(@class, 'notice')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.notice.heading" role="failure" properties="citation.vocab.notice.heading check.vocab.notice.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`notice` (section.copyright section.notice) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cip.labelled">
    <rule context="h:section[contains-token(@class, 'cip')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.cip.labelled" role="failure" properties="citation.vocab.cip.labelled check.vocab.cip.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`cip` (section.copyright section.cip) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cip.heading">
    <rule context="h:section[contains-token(@class, 'cip')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.cip.heading" role="failure" properties="citation.vocab.cip.heading check.vocab.cip.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`cip` (section.copyright section.cip) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.colophon.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'colophon')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.colophon.attribute.epub-type" role="failure" properties="citation.vocab.colophon.attribute.epub-type check.vocab.colophon.attribute.epub-type" test="contains-token(@epub:type, 'colophon')">`colophon` (section.copyright section.colophon) carries epub:type `colophon`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.colophon.attribute.role">
    <rule context="h:section[contains-token(@class, 'colophon')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.colophon.attribute.role" role="failure" properties="citation.vocab.colophon.attribute.role check.vocab.colophon.attribute.role" test="contains-token(@role, 'doc-colophon')">`colophon` (section.copyright section.colophon) carries role `doc-colophon`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.colophon.labelled">
    <rule context="h:section[contains-token(@class, 'colophon')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.colophon.labelled" role="failure" properties="citation.vocab.colophon.labelled check.vocab.colophon.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`colophon` (section.copyright section.colophon) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.colophon.heading">
    <rule context="h:section[contains-token(@class, 'colophon')][ancestor::h:section[contains-token(@class, 'copyright')]]">
      <assert id="vocab.colophon.heading" role="failure" properties="citation.vocab.colophon.heading check.vocab.colophon.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`colophon` (section.copyright section.colophon) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.dedication.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'dedication')]">
      <assert id="vocab.dedication.attribute.epub-type" role="failure" properties="citation.vocab.dedication.attribute.epub-type check.vocab.dedication.attribute.epub-type" test="contains-token(@epub:type, 'dedication')">`dedication` (section.dedication) carries epub:type `dedication`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.dedication.attribute.role">
    <rule context="h:section[contains-token(@class, 'dedication')]">
      <assert id="vocab.dedication.attribute.role" role="failure" properties="citation.vocab.dedication.attribute.role check.vocab.dedication.attribute.role" test="contains-token(@role, 'doc-dedication')">`dedication` (section.dedication) carries role `doc-dedication`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.dedication.labelled">
    <rule context="h:section[contains-token(@class, 'dedication')]">
      <assert id="vocab.dedication.labelled" role="failure" properties="citation.vocab.dedication.labelled check.vocab.dedication.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`dedication` (section.dedication) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.dedication.heading">
    <rule context="h:section[contains-token(@class, 'dedication')]">
      <assert id="vocab.dedication.heading" role="failure" properties="citation.vocab.dedication.heading check.vocab.dedication.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`dedication` (section.dedication) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epigraph.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'epigraph')]">
      <assert id="vocab.epigraph.attribute.epub-type" role="failure" properties="citation.vocab.epigraph.attribute.epub-type check.vocab.epigraph.attribute.epub-type" test="contains-token(@epub:type, 'epigraph')">`epigraph` (section.epigraph) carries epub:type `epigraph`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epigraph.attribute.role">
    <rule context="h:section[contains-token(@class, 'epigraph')]">
      <assert id="vocab.epigraph.attribute.role" role="failure" properties="citation.vocab.epigraph.attribute.role check.vocab.epigraph.attribute.role" test="contains-token(@role, 'doc-epigraph')">`epigraph` (section.epigraph) carries role `doc-epigraph`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epigraph.labelled">
    <rule context="h:section[contains-token(@class, 'epigraph')]">
      <assert id="vocab.epigraph.labelled" role="failure" properties="citation.vocab.epigraph.labelled check.vocab.epigraph.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`epigraph` (section.epigraph) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epigraph.heading">
    <rule context="h:section[contains-token(@class, 'epigraph')]">
      <assert id="vocab.epigraph.heading" role="failure" properties="citation.vocab.epigraph.heading check.vocab.epigraph.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`epigraph` (section.epigraph) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epigraph-credits.attribute.epub-type">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::h:section[contains-token(@class, 'epigraph')]][not(ancestor::h:section[contains-token(@class, 'endorsements')][ancestor::h:section[contains-token(@class, 'epigraph')]])][not(ancestor::h:figure[contains-token(@class, 'figure')][ancestor::h:section[contains-token(@class, 'epigraph')]])][not(ancestor::h:figure[contains-token(@class, 'table')][ancestor::h:section[contains-token(@class, 'epigraph')]])]">
      <assert id="vocab.epigraph-credits.attribute.epub-type" role="failure" properties="citation.vocab.epigraph-credits.attribute.epub-type check.vocab.epigraph-credits.attribute.epub-type" test="contains-token(@epub:type, 'credits')">`epigraph-credits` (section.epigraph p.credits) carries epub:type `credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epigraph-credits.attribute.role">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::h:section[contains-token(@class, 'epigraph')]][not(ancestor::h:section[contains-token(@class, 'endorsements')][ancestor::h:section[contains-token(@class, 'epigraph')]])][not(ancestor::h:figure[contains-token(@class, 'figure')][ancestor::h:section[contains-token(@class, 'epigraph')]])][not(ancestor::h:figure[contains-token(@class, 'table')][ancestor::h:section[contains-token(@class, 'epigraph')]])]">
      <assert id="vocab.epigraph-credits.attribute.role" role="failure" properties="citation.vocab.epigraph-credits.attribute.role check.vocab.epigraph-credits.attribute.role" test="contains-token(@role, 'doc-credits')">`epigraph-credits` (section.epigraph p.credits) carries role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endorsements.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'endorsements')]">
      <assert id="vocab.endorsements.attribute.epub-type" role="failure" properties="citation.vocab.endorsements.attribute.epub-type check.vocab.endorsements.attribute.epub-type" test="contains-token(@epub:type, 'frontmatter')">`endorsements` (section.endorsements) carries epub:type `frontmatter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endorsements.labelled">
    <rule context="h:section[contains-token(@class, 'endorsements')]">
      <assert id="vocab.endorsements.labelled" role="failure" properties="citation.vocab.endorsements.labelled check.vocab.endorsements.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`endorsements` (section.endorsements) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endorsements.heading">
    <rule context="h:section[contains-token(@class, 'endorsements')]">
      <assert id="vocab.endorsements.heading" role="failure" properties="citation.vocab.endorsements.heading check.vocab.endorsements.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`endorsements` (section.endorsements) opens with its heading, one of `endorsements-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endorsement-credits.attribute.epub-type">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::h:section[contains-token(@class, 'endorsements')]][not(ancestor::h:section[contains-token(@class, 'epigraph')][ancestor::h:section[contains-token(@class, 'endorsements')]])][not(ancestor::h:figure[contains-token(@class, 'figure')][ancestor::h:section[contains-token(@class, 'endorsements')]])][not(ancestor::h:figure[contains-token(@class, 'table')][ancestor::h:section[contains-token(@class, 'endorsements')]])]">
      <assert id="vocab.endorsement-credits.attribute.epub-type" role="failure" properties="citation.vocab.endorsement-credits.attribute.epub-type check.vocab.endorsement-credits.attribute.epub-type" test="contains-token(@epub:type, 'credits')">`endorsement-credits` (section.endorsements p.credits) carries epub:type `credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endorsement-credits.attribute.role">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::h:section[contains-token(@class, 'endorsements')]][not(ancestor::h:section[contains-token(@class, 'epigraph')][ancestor::h:section[contains-token(@class, 'endorsements')]])][not(ancestor::h:figure[contains-token(@class, 'figure')][ancestor::h:section[contains-token(@class, 'endorsements')]])][not(ancestor::h:figure[contains-token(@class, 'table')][ancestor::h:section[contains-token(@class, 'endorsements')]])]">
      <assert id="vocab.endorsement-credits.attribute.role" role="failure" properties="citation.vocab.endorsement-credits.attribute.role check.vocab.endorsement-credits.attribute.role" test="contains-token(@role, 'doc-credits')">`endorsement-credits` (section.endorsements p.credits) carries role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.foreword.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'foreword')]">
      <assert id="vocab.foreword.attribute.epub-type" role="failure" properties="citation.vocab.foreword.attribute.epub-type check.vocab.foreword.attribute.epub-type" test="contains-token(@epub:type, 'foreword')">`foreword` (section.foreword) carries epub:type `foreword`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.foreword.attribute.role">
    <rule context="h:section[contains-token(@class, 'foreword')]">
      <assert id="vocab.foreword.attribute.role" role="failure" properties="citation.vocab.foreword.attribute.role check.vocab.foreword.attribute.role" test="contains-token(@role, 'doc-foreword')">`foreword` (section.foreword) carries role `doc-foreword`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.foreword.labelled">
    <rule context="h:section[contains-token(@class, 'foreword')]">
      <assert id="vocab.foreword.labelled" role="failure" properties="citation.vocab.foreword.labelled check.vocab.foreword.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`foreword` (section.foreword) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.foreword.heading">
    <rule context="h:section[contains-token(@class, 'foreword')]">
      <assert id="vocab.foreword.heading" role="failure" properties="citation.vocab.foreword.heading check.vocab.foreword.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`foreword` (section.foreword) opens with its heading, one of `foreword-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.preface.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'preface')]">
      <assert id="vocab.preface.attribute.epub-type" role="failure" properties="citation.vocab.preface.attribute.epub-type check.vocab.preface.attribute.epub-type" test="contains-token(@epub:type, 'preface')">`preface` (section.preface) carries epub:type `preface`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.preface.attribute.role">
    <rule context="h:section[contains-token(@class, 'preface')]">
      <assert id="vocab.preface.attribute.role" role="failure" properties="citation.vocab.preface.attribute.role check.vocab.preface.attribute.role" test="contains-token(@role, 'doc-preface')">`preface` (section.preface) carries role `doc-preface`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.preface.labelled">
    <rule context="h:section[contains-token(@class, 'preface')]">
      <assert id="vocab.preface.labelled" role="failure" properties="citation.vocab.preface.labelled check.vocab.preface.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`preface` (section.preface) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.preface.heading">
    <rule context="h:section[contains-token(@class, 'preface')]">
      <assert id="vocab.preface.heading" role="failure" properties="citation.vocab.preface.heading check.vocab.preface.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`preface` (section.preface) opens with its heading, one of `preface-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.acknowledgements.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'acknowledgements')]">
      <assert id="vocab.acknowledgements.attribute.epub-type" role="failure" properties="citation.vocab.acknowledgements.attribute.epub-type check.vocab.acknowledgements.attribute.epub-type" test="contains-token(@epub:type, 'acknowledgments')">`acknowledgements` (section.acknowledgements) carries epub:type `acknowledgments`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.acknowledgements.attribute.role">
    <rule context="h:section[contains-token(@class, 'acknowledgements')]">
      <assert id="vocab.acknowledgements.attribute.role" role="failure" properties="citation.vocab.acknowledgements.attribute.role check.vocab.acknowledgements.attribute.role" test="contains-token(@role, 'doc-acknowledgments')">`acknowledgements` (section.acknowledgements) carries role `doc-acknowledgments`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.acknowledgements.labelled">
    <rule context="h:section[contains-token(@class, 'acknowledgements')]">
      <assert id="vocab.acknowledgements.labelled" role="failure" properties="citation.vocab.acknowledgements.labelled check.vocab.acknowledgements.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`acknowledgements` (section.acknowledgements) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.acknowledgements.heading">
    <rule context="h:section[contains-token(@class, 'acknowledgements')]">
      <assert id="vocab.acknowledgements.heading" role="failure" properties="citation.vocab.acknowledgements.heading check.vocab.acknowledgements.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`acknowledgements` (section.acknowledgements) opens with its heading, one of `acknowledgements-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'introduction')]">
      <assert id="vocab.introduction.attribute.epub-type" role="failure" properties="citation.vocab.introduction.attribute.epub-type check.vocab.introduction.attribute.epub-type" test="contains-token(@epub:type, 'introduction')">`introduction` (section.introduction) carries epub:type `introduction`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.attribute.role">
    <rule context="h:section[contains-token(@class, 'introduction')]">
      <assert id="vocab.introduction.attribute.role" role="failure" properties="citation.vocab.introduction.attribute.role check.vocab.introduction.attribute.role" test="contains-token(@role, 'doc-introduction')">`introduction` (section.introduction) carries role `doc-introduction`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.labelled">
    <rule context="h:section[contains-token(@class, 'introduction')]">
      <assert id="vocab.introduction.labelled" role="failure" properties="citation.vocab.introduction.labelled check.vocab.introduction.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`introduction` (section.introduction) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.heading">
    <rule context="h:section[contains-token(@class, 'introduction')]">
      <assert id="vocab.introduction.heading" role="failure" properties="citation.vocab.introduction.heading check.vocab.introduction.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`introduction` (section.introduction) opens with its heading, one of `introduction-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.prologue.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'prologue')]">
      <assert id="vocab.prologue.attribute.epub-type" role="failure" properties="citation.vocab.prologue.attribute.epub-type check.vocab.prologue.attribute.epub-type" test="contains-token(@epub:type, 'prologue')">`prologue` (section.prologue) carries epub:type `prologue`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.prologue.attribute.role">
    <rule context="h:section[contains-token(@class, 'prologue')]">
      <assert id="vocab.prologue.attribute.role" role="failure" properties="citation.vocab.prologue.attribute.role check.vocab.prologue.attribute.role" test="contains-token(@role, 'doc-prologue')">`prologue` (section.prologue) carries role `doc-prologue`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.prologue.labelled">
    <rule context="h:section[contains-token(@class, 'prologue')]">
      <assert id="vocab.prologue.labelled" role="failure" properties="citation.vocab.prologue.labelled check.vocab.prologue.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`prologue` (section.prologue) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.prologue.heading">
    <rule context="h:section[contains-token(@class, 'prologue')]">
      <assert id="vocab.prologue.heading" role="failure" properties="citation.vocab.prologue.heading check.vocab.prologue.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`prologue` (section.prologue) opens with its heading, one of `prologue-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.contributors.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'contributors')]">
      <assert id="vocab.contributors.attribute.epub-type" role="failure" properties="citation.vocab.contributors.attribute.epub-type check.vocab.contributors.attribute.epub-type" test="contains-token(@epub:type, 'contributors')">`contributors` (section.contributors) carries epub:type `contributors`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.contributors.labelled">
    <rule context="h:section[contains-token(@class, 'contributors')]">
      <assert id="vocab.contributors.labelled" role="failure" properties="citation.vocab.contributors.labelled check.vocab.contributors.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`contributors` (section.contributors) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.contributors.heading">
    <rule context="h:section[contains-token(@class, 'contributors')]">
      <assert id="vocab.contributors.heading" role="failure" properties="citation.vocab.contributors.heading check.vocab.contributors.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`contributors` (section.contributors) opens with its heading, one of `contributors-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.about-the-author.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'about-the-author')]">
      <assert id="vocab.about-the-author.attribute.epub-type" role="failure" properties="citation.vocab.about-the-author.attribute.epub-type check.vocab.about-the-author.attribute.epub-type" test="contains-token(@epub:type, 'contributors')">`about-the-author` (section.about-the-author) carries epub:type `contributors`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.about-the-author.labelled">
    <rule context="h:section[contains-token(@class, 'about-the-author')]">
      <assert id="vocab.about-the-author.labelled" role="failure" properties="citation.vocab.about-the-author.labelled check.vocab.about-the-author.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`about-the-author` (section.about-the-author) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.about-the-author.heading">
    <rule context="h:section[contains-token(@class, 'about-the-author')]">
      <assert id="vocab.about-the-author.heading" role="failure" properties="citation.vocab.about-the-author.heading check.vocab.about-the-author.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`about-the-author` (section.about-the-author) opens with its heading, one of `about-the-author-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.abbreviations.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'abbreviations')]">
      <assert id="vocab.abbreviations.attribute.epub-type" role="failure" properties="citation.vocab.abbreviations.attribute.epub-type check.vocab.abbreviations.attribute.epub-type" test="contains-token(@epub:type, 'glossary')">`abbreviations` (section.abbreviations) carries epub:type `glossary`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.abbreviations.attribute.role">
    <rule context="h:section[contains-token(@class, 'abbreviations')]">
      <assert id="vocab.abbreviations.attribute.role" role="failure" properties="citation.vocab.abbreviations.attribute.role check.vocab.abbreviations.attribute.role" test="contains-token(@role, 'doc-glossary')">`abbreviations` (section.abbreviations) carries role `doc-glossary`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.abbreviations.labelled">
    <rule context="h:section[contains-token(@class, 'abbreviations')]">
      <assert id="vocab.abbreviations.labelled" role="failure" properties="citation.vocab.abbreviations.labelled check.vocab.abbreviations.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`abbreviations` (section.abbreviations) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.abbreviations.heading">
    <rule context="h:section[contains-token(@class, 'abbreviations')]">
      <assert id="vocab.abbreviations.heading" role="failure" properties="citation.vocab.abbreviations.heading check.vocab.abbreviations.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`abbreviations` (section.abbreviations) opens with its heading, one of `abbreviations-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chronology.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'chronology')]">
      <assert id="vocab.chronology.attribute.epub-type" role="failure" properties="citation.vocab.chronology.attribute.epub-type check.vocab.chronology.attribute.epub-type" test="contains-token(@epub:type, 'frontmatter')">`chronology` (section.chronology) carries epub:type `frontmatter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chronology.labelled">
    <rule context="h:section[contains-token(@class, 'chronology')]">
      <assert id="vocab.chronology.labelled" role="failure" properties="citation.vocab.chronology.labelled check.vocab.chronology.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`chronology` (section.chronology) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chronology.heading">
    <rule context="h:section[contains-token(@class, 'chronology')]">
      <assert id="vocab.chronology.heading" role="failure" properties="citation.vocab.chronology.heading check.vocab.chronology.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`chronology` (section.chronology) opens with its heading, one of `chronology-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.front-matter.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'front-matter')]">
      <assert id="vocab.front-matter.attribute.epub-type" role="failure" properties="citation.vocab.front-matter.attribute.epub-type check.vocab.front-matter.attribute.epub-type" test="contains-token(@epub:type, 'frontmatter')">`front-matter` (section.front-matter) carries epub:type `frontmatter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.front-matter.labelled">
    <rule context="h:section[contains-token(@class, 'front-matter')]">
      <assert id="vocab.front-matter.labelled" role="failure" properties="citation.vocab.front-matter.labelled check.vocab.front-matter.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`front-matter` (section.front-matter) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.front-matter.heading">
    <rule context="h:section[contains-token(@class, 'front-matter')]">
      <assert id="vocab.front-matter.heading" role="failure" properties="citation.vocab.front-matter.heading check.vocab.front-matter.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`front-matter` (section.front-matter) opens with its heading, one of `front-matter-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.attribute.epub-type">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.attribute.epub-type" role="failure" properties="citation.vocab.toc.attribute.epub-type check.vocab.toc.attribute.epub-type" test="contains-token(@epub:type, 'toc')">`toc` (nav.toc) carries epub:type `toc`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.attribute.role">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.attribute.role" role="failure" properties="citation.vocab.toc.attribute.role check.vocab.toc.attribute.role" test="contains-token(@role, 'doc-toc')">`toc` (nav.toc) carries role `doc-toc`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.labelled">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.labelled" role="failure" properties="citation.vocab.toc.labelled check.vocab.toc.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`toc` (nav.toc) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.required">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.required" role="failure" properties="citation.vocab.toc.required check.vocab.toc.required" test="exists(.//*[self::h:ol[contains-token(@class, 'list')]])">`toc` (nav.toc) holds `toc-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.allowed">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.allowed" role="failure" properties="citation.vocab.toc.allowed check.vocab.toc.allowed" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6] or $c[self::h:ol[contains-token(@class, 'list')]])">`toc` (nav.toc) holds only `toc-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.heading">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.heading" role="failure" properties="citation.vocab.toc.heading check.vocab.toc.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`toc` (nav.toc) opens with its heading, one of `toc-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loi.attribute.epub-type">
    <rule context="h:nav[contains-token(@class, 'loi')]">
      <assert id="vocab.loi.attribute.epub-type" role="failure" properties="citation.vocab.loi.attribute.epub-type check.vocab.loi.attribute.epub-type" test="contains-token(@epub:type, 'loi')">`loi` (nav.loi) carries epub:type `loi`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loi.labelled">
    <rule context="h:nav[contains-token(@class, 'loi')]">
      <assert id="vocab.loi.labelled" role="failure" properties="citation.vocab.loi.labelled check.vocab.loi.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`loi` (nav.loi) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loi.heading">
    <rule context="h:nav[contains-token(@class, 'loi')]">
      <assert id="vocab.loi.heading" role="failure" properties="citation.vocab.loi.heading check.vocab.loi.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`loi` (nav.loi) opens with its heading, one of `loi-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lot.attribute.epub-type">
    <rule context="h:nav[contains-token(@class, 'lot')]">
      <assert id="vocab.lot.attribute.epub-type" role="failure" properties="citation.vocab.lot.attribute.epub-type check.vocab.lot.attribute.epub-type" test="contains-token(@epub:type, 'lot')">`lot` (nav.lot) carries epub:type `lot`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lot.labelled">
    <rule context="h:nav[contains-token(@class, 'lot')]">
      <assert id="vocab.lot.labelled" role="failure" properties="citation.vocab.lot.labelled check.vocab.lot.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`lot` (nav.lot) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lot.heading">
    <rule context="h:nav[contains-token(@class, 'lot')]">
      <assert id="vocab.lot.heading" role="failure" properties="citation.vocab.lot.heading check.vocab.lot.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`lot` (nav.lot) opens with its heading, one of `lot-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loa.attribute.epub-type">
    <rule context="h:nav[contains-token(@class, 'loa')]">
      <assert id="vocab.loa.attribute.epub-type" role="failure" properties="citation.vocab.loa.attribute.epub-type check.vocab.loa.attribute.epub-type" test="contains-token(@epub:type, 'loa')">`loa` (nav.loa) carries epub:type `loa`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loa.labelled">
    <rule context="h:nav[contains-token(@class, 'loa')]">
      <assert id="vocab.loa.labelled" role="failure" properties="citation.vocab.loa.labelled check.vocab.loa.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`loa` (nav.loa) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loa.heading">
    <rule context="h:nav[contains-token(@class, 'loa')]">
      <assert id="vocab.loa.heading" role="failure" properties="citation.vocab.loa.heading check.vocab.loa.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`loa` (nav.loa) opens with its heading, one of `loa-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lov.attribute.epub-type">
    <rule context="h:nav[contains-token(@class, 'lov')]">
      <assert id="vocab.lov.attribute.epub-type" role="failure" properties="citation.vocab.lov.attribute.epub-type check.vocab.lov.attribute.epub-type" test="contains-token(@epub:type, 'lov')">`lov` (nav.lov) carries epub:type `lov`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lov.labelled">
    <rule context="h:nav[contains-token(@class, 'lov')]">
      <assert id="vocab.lov.labelled" role="failure" properties="citation.vocab.lov.labelled check.vocab.lov.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`lov` (nav.lov) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lov.heading">
    <rule context="h:nav[contains-token(@class, 'lov')]">
      <assert id="vocab.lov.heading" role="failure" properties="citation.vocab.lov.heading check.vocab.lov.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`lov` (nav.lov) opens with its heading, one of `lov-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'part')]">
      <assert id="vocab.part.attribute.epub-type" role="failure" properties="citation.vocab.part.attribute.epub-type check.vocab.part.attribute.epub-type" test="contains-token(@epub:type, 'part')">`part` (section.part) carries epub:type `part`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part.attribute.role">
    <rule context="h:section[contains-token(@class, 'part')]">
      <assert id="vocab.part.attribute.role" role="failure" properties="citation.vocab.part.attribute.role check.vocab.part.attribute.role" test="contains-token(@role, 'doc-part')">`part` (section.part) carries role `doc-part`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part.labelled">
    <rule context="h:section[contains-token(@class, 'part')]">
      <assert id="vocab.part.labelled" role="failure" properties="citation.vocab.part.labelled check.vocab.part.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`part` (section.part) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part.heading">
    <rule context="h:section[contains-token(@class, 'part')]">
      <assert id="vocab.part.heading" role="failure" properties="citation.vocab.part.heading check.vocab.part.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`part` (section.part) opens with its heading, one of `part-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part-toc.labelled">
    <rule context="h:nav[contains-token(@class, 'part-toc')][ancestor::h:section[contains-token(@class, 'part')]]">
      <assert id="vocab.part-toc.labelled" role="failure" properties="citation.vocab.part-toc.labelled check.vocab.part-toc.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`part-toc` (section.part nav.part-toc) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part-toc.allowed">
    <rule context="h:nav[contains-token(@class, 'part-toc')][ancestor::h:section[contains-token(@class, 'part')]]">
      <assert id="vocab.part-toc.allowed" role="failure" properties="citation.vocab.part-toc.allowed check.vocab.part-toc.allowed" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6] or $c[self::h:ol[contains-token(@class, 'list')]])">`part-toc` (section.part nav.part-toc) holds only `toc-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part-toc.heading">
    <rule context="h:nav[contains-token(@class, 'part-toc')][ancestor::h:section[contains-token(@class, 'part')]]">
      <assert id="vocab.part-toc.heading" role="failure" properties="citation.vocab.part-toc.heading check.vocab.part-toc.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`part-toc` (section.part nav.part-toc) opens with its heading, one of `part-toc-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'chapter')]">
      <assert id="vocab.chapter.attribute.epub-type" role="failure" properties="citation.vocab.chapter.attribute.epub-type check.vocab.chapter.attribute.epub-type" test="contains-token(@epub:type, 'chapter')">`chapter` (section.chapter) carries epub:type `chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.attribute.role">
    <rule context="h:section[contains-token(@class, 'chapter')]">
      <assert id="vocab.chapter.attribute.role" role="failure" properties="citation.vocab.chapter.attribute.role check.vocab.chapter.attribute.role" test="contains-token(@role, 'doc-chapter')">`chapter` (section.chapter) carries role `doc-chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.labelled">
    <rule context="h:section[contains-token(@class, 'chapter')]">
      <assert id="vocab.chapter.labelled" role="failure" properties="citation.vocab.chapter.labelled check.vocab.chapter.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`chapter` (section.chapter) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.heading">
    <rule context="h:section[contains-token(@class, 'chapter')]">
      <assert id="vocab.chapter.heading" role="failure" properties="citation.vocab.chapter.heading check.vocab.chapter.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`chapter` (section.chapter) opens with its heading, one of `chapter-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.conclusion.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'conclusion')]">
      <assert id="vocab.conclusion.attribute.epub-type" role="failure" properties="citation.vocab.conclusion.attribute.epub-type check.vocab.conclusion.attribute.epub-type" test="contains-token(@epub:type, 'conclusion')">`conclusion` (section.conclusion) carries epub:type `conclusion`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.conclusion.attribute.role">
    <rule context="h:section[contains-token(@class, 'conclusion')]">
      <assert id="vocab.conclusion.attribute.role" role="failure" properties="citation.vocab.conclusion.attribute.role check.vocab.conclusion.attribute.role" test="contains-token(@role, 'doc-conclusion')">`conclusion` (section.conclusion) carries role `doc-conclusion`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.conclusion.labelled">
    <rule context="h:section[contains-token(@class, 'conclusion')]">
      <assert id="vocab.conclusion.labelled" role="failure" properties="citation.vocab.conclusion.labelled check.vocab.conclusion.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`conclusion` (section.conclusion) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.conclusion.heading">
    <rule context="h:section[contains-token(@class, 'conclusion')]">
      <assert id="vocab.conclusion.heading" role="failure" properties="citation.vocab.conclusion.heading check.vocab.conclusion.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`conclusion` (section.conclusion) opens with its heading, one of `conclusion-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epilogue.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'epilogue')]">
      <assert id="vocab.epilogue.attribute.epub-type" role="failure" properties="citation.vocab.epilogue.attribute.epub-type check.vocab.epilogue.attribute.epub-type" test="contains-token(@epub:type, 'epilogue')">`epilogue` (section.epilogue) carries epub:type `epilogue`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epilogue.attribute.role">
    <rule context="h:section[contains-token(@class, 'epilogue')]">
      <assert id="vocab.epilogue.attribute.role" role="failure" properties="citation.vocab.epilogue.attribute.role check.vocab.epilogue.attribute.role" test="contains-token(@role, 'doc-epilogue')">`epilogue` (section.epilogue) carries role `doc-epilogue`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epilogue.labelled">
    <rule context="h:section[contains-token(@class, 'epilogue')]">
      <assert id="vocab.epilogue.labelled" role="failure" properties="citation.vocab.epilogue.labelled check.vocab.epilogue.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`epilogue` (section.epilogue) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epilogue.heading">
    <rule context="h:section[contains-token(@class, 'epilogue')]">
      <assert id="vocab.epilogue.heading" role="failure" properties="citation.vocab.epilogue.heading check.vocab.epilogue.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`epilogue` (section.epilogue) opens with its heading, one of `epilogue-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.afterword.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'afterword')]">
      <assert id="vocab.afterword.attribute.epub-type" role="failure" properties="citation.vocab.afterword.attribute.epub-type check.vocab.afterword.attribute.epub-type" test="contains-token(@epub:type, 'afterword')">`afterword` (section.afterword) carries epub:type `afterword`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.afterword.attribute.role">
    <rule context="h:section[contains-token(@class, 'afterword')]">
      <assert id="vocab.afterword.attribute.role" role="failure" properties="citation.vocab.afterword.attribute.role check.vocab.afterword.attribute.role" test="contains-token(@role, 'doc-afterword')">`afterword` (section.afterword) carries role `doc-afterword`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.afterword.labelled">
    <rule context="h:section[contains-token(@class, 'afterword')]">
      <assert id="vocab.afterword.labelled" role="failure" properties="citation.vocab.afterword.labelled check.vocab.afterword.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`afterword` (section.afterword) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.afterword.heading">
    <rule context="h:section[contains-token(@class, 'afterword')]">
      <assert id="vocab.afterword.heading" role="failure" properties="citation.vocab.afterword.heading check.vocab.afterword.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`afterword` (section.afterword) opens with its heading, one of `afterword-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.section.labelled">
    <rule context="h:section[contains-token(@class, 'section')]">
      <assert id="vocab.section.labelled" role="failure" properties="citation.vocab.section.labelled check.vocab.section.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`section` (section.section) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.section.heading">
    <rule context="h:section[contains-token(@class, 'section')]">
      <assert id="vocab.section.heading" role="failure" properties="citation.vocab.section.heading check.vocab.section.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('head-a', 'head-b', 'head-c', 'head-d')])">`section` (section.section) opens with its heading, one of `head-a` or `head-b` or `head-c` or `head-d`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-endnotes.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'chapter-endnotes')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.chapter-endnotes.attribute.epub-type" role="failure" properties="citation.vocab.chapter-endnotes.attribute.epub-type check.vocab.chapter-endnotes.attribute.epub-type" test="contains-token(@epub:type, 'endnotes')">`chapter-endnotes` (section.chapter section.chapter-endnotes) carries epub:type `endnotes`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-endnotes.attribute.role">
    <rule context="h:section[contains-token(@class, 'chapter-endnotes')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.chapter-endnotes.attribute.role" role="failure" properties="citation.vocab.chapter-endnotes.attribute.role check.vocab.chapter-endnotes.attribute.role" test="contains-token(@role, 'doc-endnotes')">`chapter-endnotes` (section.chapter section.chapter-endnotes) carries role `doc-endnotes`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-endnotes.labelled">
    <rule context="h:section[contains-token(@class, 'chapter-endnotes')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.chapter-endnotes.labelled" role="failure" properties="citation.vocab.chapter-endnotes.labelled check.vocab.chapter-endnotes.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`chapter-endnotes` (section.chapter section.chapter-endnotes) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-endnotes.heading">
    <rule context="h:section[contains-token(@class, 'chapter-endnotes')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.chapter-endnotes.heading" role="failure" properties="citation.vocab.chapter-endnotes.heading check.vocab.chapter-endnotes.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`chapter-endnotes` (section.chapter section.chapter-endnotes) opens with its heading, one of `chapter-endnotes-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-references.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'chapter-references')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.chapter-references.attribute.epub-type" role="failure" properties="citation.vocab.chapter-references.attribute.epub-type check.vocab.chapter-references.attribute.epub-type" test="contains-token(@epub:type, 'bibliography')">`chapter-references` (section.chapter section.chapter-references) carries epub:type `bibliography`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-references.attribute.role">
    <rule context="h:section[contains-token(@class, 'chapter-references')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.chapter-references.attribute.role" role="failure" properties="citation.vocab.chapter-references.attribute.role check.vocab.chapter-references.attribute.role" test="contains-token(@role, 'doc-bibliography')">`chapter-references` (section.chapter section.chapter-references) carries role `doc-bibliography`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-references.labelled">
    <rule context="h:section[contains-token(@class, 'chapter-references')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.chapter-references.labelled" role="failure" properties="citation.vocab.chapter-references.labelled check.vocab.chapter-references.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`chapter-references` (section.chapter section.chapter-references) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-references.heading">
    <rule context="h:section[contains-token(@class, 'chapter-references')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.chapter-references.heading" role="failure" properties="citation.vocab.chapter-references.heading check.vocab.chapter-references.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`chapter-references` (section.chapter section.chapter-references) opens with its heading, one of `chapter-references-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.questions.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'questions')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.questions.attribute.epub-type" role="failure" properties="citation.vocab.questions.attribute.epub-type check.vocab.questions.attribute.epub-type" test="contains-token(@epub:type, 'assessments')">`questions` (section.chapter section.questions) carries epub:type `assessments`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.questions.labelled">
    <rule context="h:section[contains-token(@class, 'questions')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.questions.labelled" role="failure" properties="citation.vocab.questions.labelled check.vocab.questions.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`questions` (section.chapter section.questions) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.questions.heading">
    <rule context="h:section[contains-token(@class, 'questions')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.questions.heading" role="failure" properties="citation.vocab.questions.heading check.vocab.questions.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`questions` (section.chapter section.questions) opens with its heading, one of `questions-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.review.labelled">
    <rule context="h:section[contains-token(@class, 'review')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.review.labelled" role="failure" properties="citation.vocab.review.labelled check.vocab.review.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`review` (section.chapter section.review) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.review.heading">
    <rule context="h:section[contains-token(@class, 'review')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.review.heading" role="failure" properties="citation.vocab.review.heading check.vocab.review.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`review` (section.chapter section.review) opens with its heading, one of `review-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.summary.labelled">
    <rule context="h:section[contains-token(@class, 'summary')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.summary.labelled" role="failure" properties="citation.vocab.summary.labelled check.vocab.summary.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`summary` (section.chapter section.summary) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.summary.heading">
    <rule context="h:section[contains-token(@class, 'summary')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.summary.heading" role="failure" properties="citation.vocab.summary.heading check.vocab.summary.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`summary` (section.chapter section.summary) opens with its heading, one of `summary-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.further-reading.labelled">
    <rule context="h:section[contains-token(@class, 'further-reading')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.further-reading.labelled" role="failure" properties="citation.vocab.further-reading.labelled check.vocab.further-reading.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`further-reading` (section.chapter section.further-reading) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.further-reading.heading">
    <rule context="h:section[contains-token(@class, 'further-reading')][ancestor::h:section[contains-token(@class, 'chapter')]]">
      <assert id="vocab.further-reading.heading" role="failure" properties="citation.vocab.further-reading.heading check.vocab.further-reading.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`further-reading` (section.chapter section.further-reading) opens with its heading, one of `further-reading-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.appendix.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'appendix')]">
      <assert id="vocab.appendix.attribute.epub-type" role="failure" properties="citation.vocab.appendix.attribute.epub-type check.vocab.appendix.attribute.epub-type" test="contains-token(@epub:type, 'appendix')">`appendix` (section.appendix) carries epub:type `appendix`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.appendix.attribute.role">
    <rule context="h:section[contains-token(@class, 'appendix')]">
      <assert id="vocab.appendix.attribute.role" role="failure" properties="citation.vocab.appendix.attribute.role check.vocab.appendix.attribute.role" test="contains-token(@role, 'doc-appendix')">`appendix` (section.appendix) carries role `doc-appendix`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.appendix.labelled">
    <rule context="h:section[contains-token(@class, 'appendix')]">
      <assert id="vocab.appendix.labelled" role="failure" properties="citation.vocab.appendix.labelled check.vocab.appendix.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`appendix` (section.appendix) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.appendix.heading">
    <rule context="h:section[contains-token(@class, 'appendix')]">
      <assert id="vocab.appendix.heading" role="failure" properties="citation.vocab.appendix.heading check.vocab.appendix.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`appendix` (section.appendix) opens with its heading, one of `appendix-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnotes.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'endnotes')]">
      <assert id="vocab.endnotes.attribute.epub-type" role="failure" properties="citation.vocab.endnotes.attribute.epub-type check.vocab.endnotes.attribute.epub-type" test="contains-token(@epub:type, 'endnotes')">`endnotes` (section.endnotes) carries epub:type `endnotes`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnotes.attribute.role">
    <rule context="h:section[contains-token(@class, 'endnotes')]">
      <assert id="vocab.endnotes.attribute.role" role="failure" properties="citation.vocab.endnotes.attribute.role check.vocab.endnotes.attribute.role" test="contains-token(@role, 'doc-endnotes')">`endnotes` (section.endnotes) carries role `doc-endnotes`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnotes.labelled">
    <rule context="h:section[contains-token(@class, 'endnotes')]">
      <assert id="vocab.endnotes.labelled" role="failure" properties="citation.vocab.endnotes.labelled check.vocab.endnotes.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`endnotes` (section.endnotes) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnotes.required">
    <rule context="h:section[contains-token(@class, 'endnotes')]">
      <assert id="vocab.endnotes.required" role="failure" properties="citation.vocab.endnotes.required check.vocab.endnotes.required" test="exists(.//*[self::h:ol[contains-token(@class, 'list')]])">`endnotes` (section.endnotes) holds `endnote-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnotes.heading">
    <rule context="h:section[contains-token(@class, 'endnotes')]">
      <assert id="vocab.endnotes.heading" role="failure" properties="citation.vocab.endnotes.heading check.vocab.endnotes.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`endnotes` (section.endnotes) opens with its heading, one of `endnotes-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnote.attribute.epub-type">
    <rule context="h:li[contains-token(@class, 'endnote')][ancestor::h:section[contains-token(@class, 'endnotes')]]">
      <assert id="vocab.endnote.attribute.epub-type" role="failure" properties="citation.vocab.endnote.attribute.epub-type check.vocab.endnote.attribute.epub-type" test="contains-token(@epub:type, 'endnote')">`endnote` (section.endnotes li.endnote) carries epub:type `endnote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'glossary')]">
      <assert id="vocab.glossary.attribute.epub-type" role="failure" properties="citation.vocab.glossary.attribute.epub-type check.vocab.glossary.attribute.epub-type" test="contains-token(@epub:type, 'glossary')">`glossary` (section.glossary) carries epub:type `glossary`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary.attribute.role">
    <rule context="h:section[contains-token(@class, 'glossary')]">
      <assert id="vocab.glossary.attribute.role" role="failure" properties="citation.vocab.glossary.attribute.role check.vocab.glossary.attribute.role" test="contains-token(@role, 'doc-glossary')">`glossary` (section.glossary) carries role `doc-glossary`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary.labelled">
    <rule context="h:section[contains-token(@class, 'glossary')]">
      <assert id="vocab.glossary.labelled" role="failure" properties="citation.vocab.glossary.labelled check.vocab.glossary.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`glossary` (section.glossary) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary.heading">
    <rule context="h:section[contains-token(@class, 'glossary')]">
      <assert id="vocab.glossary.heading" role="failure" properties="citation.vocab.glossary.heading check.vocab.glossary.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`glossary` (section.glossary) opens with its heading, one of `glossary-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary-term.attribute.role">
    <rule context="h:dt[contains-token(@class, 'term')][ancestor::h:section[contains-token(@class, 'glossary')]]">
      <assert id="vocab.glossary-term.attribute.role" role="failure" properties="citation.vocab.glossary-term.attribute.role check.vocab.glossary-term.attribute.role" test="contains-token(@role, 'term')">`glossary-term` (section.glossary dt.term) carries role `term`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary-definition.attribute.role">
    <rule context="h:dd[contains-token(@class, 'definition')][ancestor::h:section[contains-token(@class, 'glossary')]]">
      <assert id="vocab.glossary-definition.attribute.role" role="failure" properties="citation.vocab.glossary-definition.attribute.role check.vocab.glossary-definition.attribute.role" test="contains-token(@role, 'definition')">`glossary-definition` (section.glossary dd.definition) carries role `definition`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'bibliography')]">
      <assert id="vocab.bibliography.attribute.epub-type" role="failure" properties="citation.vocab.bibliography.attribute.epub-type check.vocab.bibliography.attribute.epub-type" test="contains-token(@epub:type, 'bibliography')">`bibliography` (section.bibliography) carries epub:type `bibliography`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.attribute.role">
    <rule context="h:section[contains-token(@class, 'bibliography')]">
      <assert id="vocab.bibliography.attribute.role" role="failure" properties="citation.vocab.bibliography.attribute.role check.vocab.bibliography.attribute.role" test="contains-token(@role, 'doc-bibliography')">`bibliography` (section.bibliography) carries role `doc-bibliography`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.labelled">
    <rule context="h:section[contains-token(@class, 'bibliography')]">
      <assert id="vocab.bibliography.labelled" role="failure" properties="citation.vocab.bibliography.labelled check.vocab.bibliography.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`bibliography` (section.bibliography) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.heading">
    <rule context="h:section[contains-token(@class, 'bibliography')]">
      <assert id="vocab.bibliography.heading" role="failure" properties="citation.vocab.bibliography.heading check.vocab.bibliography.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`bibliography` (section.bibliography) opens with its heading, one of `bibliography-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography-entry.attribute.epub-type">
    <rule context="h:p[contains-token(@class, 'entry')][ancestor::h:section[contains-token(@class, 'bibliography')]]">
      <assert id="vocab.bibliography-entry.attribute.epub-type" role="failure" properties="citation.vocab.bibliography-entry.attribute.epub-type check.vocab.bibliography-entry.attribute.epub-type" test="contains-token(@epub:type, 'biblioentry')">`bibliography-entry` (section.bibliography p.entry) carries epub:type `biblioentry`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.answers.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'answers')]">
      <assert id="vocab.answers.attribute.epub-type" role="failure" properties="citation.vocab.answers.attribute.epub-type check.vocab.answers.attribute.epub-type" test="contains-token(@epub:type, 'answers')">`answers` (section.answers) carries epub:type `answers`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.answers.labelled">
    <rule context="h:section[contains-token(@class, 'answers')]">
      <assert id="vocab.answers.labelled" role="failure" properties="citation.vocab.answers.labelled check.vocab.answers.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`answers` (section.answers) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.answers.heading">
    <rule context="h:section[contains-token(@class, 'answers')]">
      <assert id="vocab.answers.heading" role="failure" properties="citation.vocab.answers.heading check.vocab.answers.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`answers` (section.answers) opens with its heading, one of `answers-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'index')]">
      <assert id="vocab.index.attribute.epub-type" role="failure" properties="citation.vocab.index.attribute.epub-type check.vocab.index.attribute.epub-type" test="contains-token(@epub:type, 'index')">`index` (section.index) carries epub:type `index`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index.attribute.role">
    <rule context="h:section[contains-token(@class, 'index')]">
      <assert id="vocab.index.attribute.role" role="failure" properties="citation.vocab.index.attribute.role check.vocab.index.attribute.role" test="contains-token(@role, 'doc-index')">`index` (section.index) carries role `doc-index`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index.labelled">
    <rule context="h:section[contains-token(@class, 'index')]">
      <assert id="vocab.index.labelled" role="failure" properties="citation.vocab.index.labelled check.vocab.index.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`index` (section.index) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index.allowed">
    <rule context="h:section[contains-token(@class, 'index')]">
      <assert id="vocab.index.allowed" role="failure" properties="citation.vocab.index.allowed check.vocab.index.allowed" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6] or $c[self::h:section[contains-token(@class, 'index-group')] or self::h:ul[contains-token(@class, 'list')] or self::h:span[contains-token(@class, 'pagebreak')]])">`index` (section.index) holds only `index-group` or `index-list` or `pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index.heading">
    <rule context="h:section[contains-token(@class, 'index')]">
      <assert id="vocab.index.heading" role="failure" properties="citation.vocab.index.heading check.vocab.index.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`index` (section.index) opens with its heading, one of `index-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-group.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'index-group')][ancestor::h:section[contains-token(@class, 'index')]]">
      <assert id="vocab.index-group.attribute.epub-type" role="failure" properties="citation.vocab.index-group.attribute.epub-type check.vocab.index-group.attribute.epub-type" test="contains-token(@epub:type, 'index-group')">`index-group` (section.index section.index-group) carries epub:type `index-group`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-group.labelled">
    <rule context="h:section[contains-token(@class, 'index-group')][ancestor::h:section[contains-token(@class, 'index')]]">
      <assert id="vocab.index-group.labelled" role="failure" properties="citation.vocab.index-group.labelled check.vocab.index-group.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`index-group` (section.index section.index-group) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-group.heading">
    <rule context="h:section[contains-token(@class, 'index-group')][ancestor::h:section[contains-token(@class, 'index')]]">
      <assert id="vocab.index-group.heading" role="failure" properties="citation.vocab.index-group.heading check.vocab.index-group.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('letter')])">`index-group` (section.index section.index-group) opens with its heading, one of `index-letter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-entry.attribute.epub-type">
    <rule context="h:li[contains-token(@class, 'entry')][ancestor::h:section[contains-token(@class, 'index')]]">
      <assert id="vocab.index-entry.attribute.epub-type" role="failure" properties="citation.vocab.index-entry.attribute.epub-type check.vocab.index-entry.attribute.epub-type" test="contains-token(@epub:type, 'index-entry')">`index-entry` (section.index li.entry) carries epub:type `index-entry`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.back-matter.attribute.epub-type">
    <rule context="h:section[contains-token(@class, 'back-matter')]">
      <assert id="vocab.back-matter.attribute.epub-type" role="failure" properties="citation.vocab.back-matter.attribute.epub-type check.vocab.back-matter.attribute.epub-type" test="contains-token(@epub:type, 'backmatter')">`back-matter` (section.back-matter) carries epub:type `backmatter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.back-matter.labelled">
    <rule context="h:section[contains-token(@class, 'back-matter')]">
      <assert id="vocab.back-matter.labelled" role="failure" properties="citation.vocab.back-matter.labelled check.vocab.back-matter.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`back-matter` (section.back-matter) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.back-matter.heading">
    <rule context="h:section[contains-token(@class, 'back-matter')]">
      <assert id="vocab.back-matter.heading" role="failure" properties="citation.vocab.back-matter.heading check.vocab.back-matter.heading" test="exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`back-matter` (section.back-matter) opens with its heading, one of `back-matter-title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.box.labelled">
    <rule context="h:aside[contains-token(@class, 'box')]">
      <assert id="vocab.box.labelled" role="warning" properties="citation.vocab.box.labelled check.vocab.box.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`box` (aside.box) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.box.heading">
    <rule context="h:aside[contains-token(@class, 'box')]">
      <assert id="vocab.box.heading" role="warning" properties="citation.vocab.box.heading check.vocab.box.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`box` (aside.box) opens with its heading, one of `box-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.tip.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, 'tip')]">
      <assert id="vocab.tip.attribute.epub-type" role="failure" properties="citation.vocab.tip.attribute.epub-type check.vocab.tip.attribute.epub-type" test="contains-token(@epub:type, 'tip')">`tip` (aside.tip) carries epub:type `tip`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.tip.attribute.role">
    <rule context="h:aside[contains-token(@class, 'tip')]">
      <assert id="vocab.tip.attribute.role" role="failure" properties="citation.vocab.tip.attribute.role check.vocab.tip.attribute.role" test="contains-token(@role, 'doc-tip')">`tip` (aside.tip) carries role `doc-tip`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.tip.labelled">
    <rule context="h:aside[contains-token(@class, 'tip')]">
      <assert id="vocab.tip.labelled" role="failure" properties="citation.vocab.tip.labelled check.vocab.tip.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`tip` (aside.tip) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.tip.heading">
    <rule context="h:aside[contains-token(@class, 'tip')]">
      <assert id="vocab.tip.heading" role="failure" properties="citation.vocab.tip.heading check.vocab.tip.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`tip` (aside.tip) opens with its heading, one of `tip-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice-box.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, 'notice')]">
      <assert id="vocab.notice-box.attribute.epub-type" role="failure" properties="citation.vocab.notice-box.attribute.epub-type check.vocab.notice-box.attribute.epub-type" test="contains-token(@epub:type, 'notice')">`notice-box` (aside.notice) carries epub:type `notice`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice-box.attribute.role">
    <rule context="h:aside[contains-token(@class, 'notice')]">
      <assert id="vocab.notice-box.attribute.role" role="failure" properties="citation.vocab.notice-box.attribute.role check.vocab.notice-box.attribute.role" test="contains-token(@role, 'note')">`notice-box` (aside.notice) carries role `note`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice-box.labelled">
    <rule context="h:aside[contains-token(@class, 'notice')]">
      <assert id="vocab.notice-box.labelled" role="failure" properties="citation.vocab.notice-box.labelled check.vocab.notice-box.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`notice-box` (aside.notice) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice-box.heading">
    <rule context="h:aside[contains-token(@class, 'notice')]">
      <assert id="vocab.notice-box.heading" role="failure" properties="citation.vocab.notice-box.heading check.vocab.notice-box.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`notice-box` (aside.notice) opens with its heading, one of `notice-box-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.warning.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, 'warning')]">
      <assert id="vocab.warning.attribute.epub-type" role="failure" properties="citation.vocab.warning.attribute.epub-type check.vocab.warning.attribute.epub-type" test="contains-token(@epub:type, 'warning')">`warning` (aside.warning) carries epub:type `warning`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.warning.labelled">
    <rule context="h:aside[contains-token(@class, 'warning')]">
      <assert id="vocab.warning.labelled" role="failure" properties="citation.vocab.warning.labelled check.vocab.warning.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`warning` (aside.warning) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.warning.heading">
    <rule context="h:aside[contains-token(@class, 'warning')]">
      <assert id="vocab.warning.heading" role="failure" properties="citation.vocab.warning.heading check.vocab.warning.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`warning` (aside.warning) opens with its heading, one of `warning-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-objectives.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, 'learning-objectives')]">
      <assert id="vocab.learning-objectives.attribute.epub-type" role="failure" properties="citation.vocab.learning-objectives.attribute.epub-type check.vocab.learning-objectives.attribute.epub-type" test="contains-token(@epub:type, 'learning-objectives')">`learning-objectives` (aside.learning-objectives) carries epub:type `learning-objectives`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-objectives.labelled">
    <rule context="h:aside[contains-token(@class, 'learning-objectives')]">
      <assert id="vocab.learning-objectives.labelled" role="failure" properties="citation.vocab.learning-objectives.labelled check.vocab.learning-objectives.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`learning-objectives` (aside.learning-objectives) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-objectives.heading">
    <rule context="h:aside[contains-token(@class, 'learning-objectives')]">
      <assert id="vocab.learning-objectives.heading" role="failure" properties="citation.vocab.learning-objectives.heading check.vocab.learning-objectives.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`learning-objectives` (aside.learning-objectives) opens with its heading, one of `learning-objectives-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-outcomes.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, 'learning-outcomes')]">
      <assert id="vocab.learning-outcomes.attribute.epub-type" role="failure" properties="citation.vocab.learning-outcomes.attribute.epub-type check.vocab.learning-outcomes.attribute.epub-type" test="contains-token(@epub:type, 'learning-outcomes')">`learning-outcomes` (aside.learning-outcomes) carries epub:type `learning-outcomes`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-outcomes.labelled">
    <rule context="h:aside[contains-token(@class, 'learning-outcomes')]">
      <assert id="vocab.learning-outcomes.labelled" role="failure" properties="citation.vocab.learning-outcomes.labelled check.vocab.learning-outcomes.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`learning-outcomes` (aside.learning-outcomes) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-outcomes.heading">
    <rule context="h:aside[contains-token(@class, 'learning-outcomes')]">
      <assert id="vocab.learning-outcomes.heading" role="failure" properties="citation.vocab.learning-outcomes.heading check.vocab.learning-outcomes.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`learning-outcomes` (aside.learning-outcomes) opens with its heading, one of `learning-outcomes-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.practice.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, 'practice')]">
      <assert id="vocab.practice.attribute.epub-type" role="failure" properties="citation.vocab.practice.attribute.epub-type check.vocab.practice.attribute.epub-type" test="contains-token(@epub:type, 'practice')">`practice` (aside.practice) carries epub:type `practice`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.practice.labelled">
    <rule context="h:aside[contains-token(@class, 'practice')]">
      <assert id="vocab.practice.labelled" role="failure" properties="citation.vocab.practice.labelled check.vocab.practice.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`practice` (aside.practice) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.practice.heading">
    <rule context="h:aside[contains-token(@class, 'practice')]">
      <assert id="vocab.practice.heading" role="failure" properties="citation.vocab.practice.heading check.vocab.practice.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`practice` (aside.practice) opens with its heading, one of `practice-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.case-study.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, 'case-study')]">
      <assert id="vocab.case-study.attribute.epub-type" role="failure" properties="citation.vocab.case-study.attribute.epub-type check.vocab.case-study.attribute.epub-type" test="contains-token(@epub:type, 'case-study')">`case-study` (aside.case-study) carries epub:type `case-study`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.case-study.labelled">
    <rule context="h:aside[contains-token(@class, 'case-study')]">
      <assert id="vocab.case-study.labelled" role="failure" properties="citation.vocab.case-study.labelled check.vocab.case-study.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`case-study` (aside.case-study) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.case-study.heading">
    <rule context="h:aside[contains-token(@class, 'case-study')]">
      <assert id="vocab.case-study.heading" role="failure" properties="citation.vocab.case-study.heading check.vocab.case-study.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`case-study` (aside.case-study) opens with its heading, one of `case-study-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.footnote.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, 'footnote')]">
      <assert id="vocab.footnote.attribute.epub-type" role="failure" properties="citation.vocab.footnote.attribute.epub-type check.vocab.footnote.attribute.epub-type" test="contains-token(@epub:type, 'footnote')">`footnote` (aside.footnote) carries epub:type `footnote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.footnote.attribute.role">
    <rule context="h:aside[contains-token(@class, 'footnote')]">
      <assert id="vocab.footnote.attribute.role" role="failure" properties="citation.vocab.footnote.attribute.role check.vocab.footnote.attribute.role" test="contains-token(@role, 'doc-footnote')">`footnote` (aside.footnote) carries role `doc-footnote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.footnote.heading">
    <rule context="h:aside[contains-token(@class, 'footnote')]">
      <assert id="vocab.footnote.heading" role="failure" properties="citation.vocab.footnote.heading check.vocab.footnote.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`footnote` (aside.footnote) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.note.backlink">
    <rule context="h:aside[contains-token(@class, 'footnote')]">
      <assert id="note.backlink" role="failure" properties="citation.note.backlink" test="exists((.//h:a)[1][contains-token(@role, 'doc-backlink')])">A note's first link is a backlink to its reference.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pullquote.attribute.epub-type">
    <rule context="h:aside[contains-token(@class, 'pullquote')]">
      <assert id="vocab.pullquote.attribute.epub-type" role="failure" properties="citation.vocab.pullquote.attribute.epub-type check.vocab.pullquote.attribute.epub-type" test="contains-token(@epub:type, 'pullquote')">`pullquote` (aside.pullquote) carries epub:type `pullquote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pullquote.attribute.role">
    <rule context="h:aside[contains-token(@class, 'pullquote')]">
      <assert id="vocab.pullquote.attribute.role" role="failure" properties="citation.vocab.pullquote.attribute.role check.vocab.pullquote.attribute.role" test="contains-token(@role, 'doc-pullquote')">`pullquote` (aside.pullquote) carries role `doc-pullquote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pullquote.labelled">
    <rule context="h:aside[contains-token(@class, 'pullquote')]">
      <assert id="vocab.pullquote.labelled" role="failure" properties="citation.vocab.pullquote.labelled check.vocab.pullquote.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`pullquote` (aside.pullquote) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pullquote.heading">
    <rule context="h:aside[contains-token(@class, 'pullquote')]">
      <assert id="vocab.pullquote.heading" role="failure" properties="citation.vocab.pullquote.heading check.vocab.pullquote.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">`pullquote` (aside.pullquote) has no heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.poetry-credits.attribute.epub-type">
    <rule context="h:p[contains-token(@class, 'poetry-credits')]">
      <assert id="vocab.poetry-credits.attribute.epub-type" role="failure" properties="citation.vocab.poetry-credits.attribute.epub-type check.vocab.poetry-credits.attribute.epub-type" test="contains-token(@epub:type, 'credits')">`poetry-credits` (p.poetry-credits) carries epub:type `credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.poetry-credits.attribute.role">
    <rule context="h:p[contains-token(@class, 'poetry-credits')]">
      <assert id="vocab.poetry-credits.attribute.role" role="failure" properties="citation.vocab.poetry-credits.attribute.role check.vocab.poetry-credits.attribute.role" test="contains-token(@role, 'doc-credits')">`poetry-credits` (p.poetry-credits) carries role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.source.attribute.epub-type">
    <rule context="h:p[contains-token(@class, 'source')]">
      <assert id="vocab.source.attribute.epub-type" role="failure" properties="citation.vocab.source.attribute.epub-type check.vocab.source.attribute.epub-type" test="contains-token(@epub:type, 'credits')">`source` (p.source) carries epub:type `credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.source.attribute.role">
    <rule context="h:p[contains-token(@class, 'source')]">
      <assert id="vocab.source.attribute.role" role="failure" properties="citation.vocab.source.attribute.role check.vocab.source.attribute.role" test="contains-token(@role, 'doc-credits')">`source` (p.source) carries role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.columns.allowed">
    <rule context="h:div[contains-token(@class, 'columns')]">
      <assert id="vocab.columns.allowed" role="failure" properties="citation.vocab.columns.allowed check.vocab.columns.allowed" test="every $c in * satisfies ($c[self::h:div[contains-token(@class, 'column')]])">`columns` (div.columns) holds only `column`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.figure.required">
    <rule context="h:figure[contains-token(@class, 'figure')]">
      <assert id="vocab.figure.required" role="failure" properties="citation.vocab.figure.required check.vocab.figure.required" test="exists(.//*[self::h:figcaption[contains-token(@class, 'caption')]])">`figure` (figure.figure) holds `figure-caption`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.figure.nav">
    <rule context="h:figure[contains-token(@class, 'figure')]">
      <assert id="vocab.figure.nav" role="failure" properties="citation.vocab.figure.nav check.vocab.figure.nav" test="exists(@id)">`figure` (figure.figure) carries an id, for the `loi` list to point at.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.fig.figure.structure">
    <rule context="h:figure[contains-token(@class, 'figure')]">
      <assert id="fig.figure.structure" role="failure" properties="citation.fig.figure.structure" test="count(.//h:img) = 1 and exists(h:figcaption) and empty(.//h:table)">A figure holds one image and a caption, and never a table.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.figure-credits.attribute.epub-type">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::h:figure[contains-token(@class, 'figure')]][not(ancestor::h:section[contains-token(@class, 'epigraph')][ancestor::h:figure[contains-token(@class, 'figure')]])][not(ancestor::h:section[contains-token(@class, 'endorsements')][ancestor::h:figure[contains-token(@class, 'figure')]])][not(ancestor::h:figure[contains-token(@class, 'table')][ancestor::h:figure[contains-token(@class, 'figure')]])]">
      <assert id="vocab.figure-credits.attribute.epub-type" role="failure" properties="citation.vocab.figure-credits.attribute.epub-type check.vocab.figure-credits.attribute.epub-type" test="contains-token(@epub:type, 'credits')">`figure-credits` (figure.figure p.credits) carries epub:type `credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.figure-credits.attribute.role">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::h:figure[contains-token(@class, 'figure')]][not(ancestor::h:section[contains-token(@class, 'epigraph')][ancestor::h:figure[contains-token(@class, 'figure')]])][not(ancestor::h:section[contains-token(@class, 'endorsements')][ancestor::h:figure[contains-token(@class, 'figure')]])][not(ancestor::h:figure[contains-token(@class, 'table')][ancestor::h:figure[contains-token(@class, 'figure')]])]">
      <assert id="vocab.figure-credits.attribute.role" role="failure" properties="citation.vocab.figure-credits.attribute.role check.vocab.figure-credits.attribute.role" test="contains-token(@role, 'doc-credits')">`figure-credits` (figure.figure p.credits) carries role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.fig.details.pairing">
    <rule context="h:details">
      <assert id="fig.details.pairing" role="failure" properties="citation.fig.details.pairing" test="contains-token(@class, 'transcript') or (let $id := @id return exists(preceding-sibling::*[1][self::h:figure][@aria-details = $id]) and exists(h:summary))">A long description immediately follows the figure that points at it with aria-details, and has a summary.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table-figure.required">
    <rule context="h:figure[contains-token(@class, 'table')]">
      <assert id="vocab.table-figure.required" role="failure" properties="citation.vocab.table-figure.required check.vocab.table-figure.required" test="exists(.//*[self::h:figcaption[contains-token(@class, 'caption')]])">`table-figure` (figure.table) holds `table-caption`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table-figure.nav">
    <rule context="h:figure[contains-token(@class, 'table')]">
      <assert id="vocab.table-figure.nav" role="failure" properties="citation.vocab.table-figure.nav check.vocab.table-figure.nav" test="exists(@id)">`table-figure` (figure.table) carries an id, for the `lot` list to point at.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.caption">
    <rule context="h:figure[contains-token(@class, 'table')]">
      <assert id="table.caption" role="warning" properties="citation.table.caption" test="exists(h:figcaption)">A table figure carries a caption.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table-credits.attribute.epub-type">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::h:figure[contains-token(@class, 'table')]][not(ancestor::h:section[contains-token(@class, 'epigraph')][ancestor::h:figure[contains-token(@class, 'table')]])][not(ancestor::h:section[contains-token(@class, 'endorsements')][ancestor::h:figure[contains-token(@class, 'table')]])][not(ancestor::h:figure[contains-token(@class, 'figure')][ancestor::h:figure[contains-token(@class, 'table')]])]">
      <assert id="vocab.table-credits.attribute.epub-type" role="failure" properties="citation.vocab.table-credits.attribute.epub-type check.vocab.table-credits.attribute.epub-type" test="contains-token(@epub:type, 'credits')">`table-credits` (figure.table p.credits) carries epub:type `credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table-credits.attribute.role">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::h:figure[contains-token(@class, 'table')]][not(ancestor::h:section[contains-token(@class, 'epigraph')][ancestor::h:figure[contains-token(@class, 'table')]])][not(ancestor::h:section[contains-token(@class, 'endorsements')][ancestor::h:figure[contains-token(@class, 'table')]])][not(ancestor::h:figure[contains-token(@class, 'figure')][ancestor::h:figure[contains-token(@class, 'table')]])]">
      <assert id="vocab.table-credits.attribute.role" role="failure" properties="citation.vocab.table-credits.attribute.role check.vocab.table-credits.attribute.role" test="contains-token(@role, 'doc-credits')">`table-credits` (figure.table p.credits) carries role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.wrapper">
    <rule context="h:div[contains-token(@class, 'table')][ancestor::h:figure[contains-token(@class, 'table')]]">
      <assert id="table.wrapper" role="warning" properties="citation.table.wrapper" test="@tabindex = '0' and exists(h:table)">The table wrapper is focusable (tabindex 0) and holds the table.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table.attribute.role">
    <rule context="h:table">
      <assert id="vocab.table.attribute.role" role="failure" properties="citation.vocab.table.attribute.role check.vocab.table.attribute.role" test="contains-token(@role, 'table')">`table` (table) carries role `table`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.header-cell.attribute.scope">
    <rule context="h:th">
      <assert id="vocab.header-cell.attribute.scope" role="failure" properties="citation.vocab.header-cell.attribute.scope check.vocab.header-cell.attribute.scope" test="@scope = ('col', 'row', 'colgroup', 'rowgroup')">`header-cell` (th) carries scope with one of col, row, colgroup, rowgroup.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.av.audio.transcript">
    <rule context="h:audio">
      <assert id="av.audio.transcript" role="failure" properties="citation.av.audio.transcript" test="exists(@controls) and (let $d := @aria-details return exists(following-sibling::*[1][self::h:details][contains-token(@class, 'transcript')][@id = $d]))">An audio element has controls, and its transcript follows it, named by aria-details.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.av.video.captions">
    <rule context="h:video">
      <assert id="av.video.captions" role="failure" properties="citation.av.video.captions" test="exists(@controls) and exists(h:track[@kind = 'captions'][@srclang][@label]) and (let $d := @aria-details return exists(following-sibling::*[1][self::h:details][contains-token(@class, 'transcript')][@id = $d]))">A video has controls and a captions track with its language and label, and its transcript follows it, named by aria-details.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.av.transcript.pairing">
    <rule context="h:details[contains-token(@class, 'transcript')]">
      <assert id="av.transcript.pairing" role="failure" properties="citation.av.transcript.pairing" test="let $id := @id return exists(preceding-sibling::*[1][self::h:audio or self::h:video][@aria-details = $id]) and exists(h:summary)">A transcript immediately follows the audio or video that names it with aria-details, and has a summary.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.note.ref.role">
    <rule context="h:span[contains-token(@class, 'note-reference')]">
      <assert id="note.ref.role" role="failure" properties="citation.note.ref.role" test="exists(h:a[contains-token(@role, 'doc-noteref')][contains(@href, '#')])">A note reference holds a link with role doc-noteref to its note.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.language.attribute.lang">
    <rule context="h:span[contains-token(@class, 'lang')]">
      <assert id="vocab.language.attribute.lang" role="failure" properties="citation.vocab.language.attribute.lang check.vocab.language.attribute.lang" test="matches(@lang, '^(?:[A-Za-z]{2,3}(-[A-Za-z0-9]{1,8})*)$')">`language` (span.lang) carries lang with a value of the set `language`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.lang.spans">
    <rule context="h:span[contains-token(@class, 'lang')]">
      <assert id="struct.lang.spans" role="warning" properties="citation.struct.lang.spans" test="exists(@lang) and @lang = @xml:lang">A language run carries lang and xml:lang, equal.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.right-to-left.attribute.dir">
    <rule context="h:span[contains-token(@class, 'rtl')]">
      <assert id="vocab.right-to-left.attribute.dir" role="failure" properties="citation.vocab.right-to-left.attribute.dir check.vocab.right-to-left.attribute.dir" test="@dir = 'rtl'">`right-to-left` (span.rtl) carries dir `rtl`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.dir">
    <rule context="h:span[contains-token(@class, 'rtl')]">
      <assert id="struct.dir" role="warning" properties="citation.struct.dir" test="@dir = 'rtl'">A right-to-left run carries dir=&quot;rtl&quot;.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.bpp.listing.language">
    <rule context="h:pre[contains-token(@class, 'code-listing')]">
      <assert id="bpp.listing.language" role="warning" properties="citation.bpp.listing.language" test="exists(@data-language) and normalize-space(@data-language) != ''">Every code listing names its language in data-language.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.listing.required">
    <rule context="h:figure[contains-token(@class, 'listing')]">
      <assert id="vocab.listing.required" role="failure" properties="citation.vocab.listing.required check.vocab.listing.required" test="exists(.//*[self::h:figcaption[contains-token(@class, 'caption')]])">`listing` (figure.listing) holds `listing-caption`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.listing.nav">
    <rule context="h:figure[contains-token(@class, 'listing')]">
      <assert id="vocab.listing.nav" role="failure" properties="citation.vocab.listing.nav check.vocab.listing.nav" test="exists(@id)">`listing` (figure.listing) carries an id, for the `loi` list to point at.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.bpp.listing.structure">
    <rule context="h:figure[contains-token(@class, 'listing')]">
      <assert id="bpp.listing.structure" role="failure" properties="citation.bpp.listing.structure" test="count(h:pre[contains-token(@class, 'code-listing')]) = 1 and exists(h:figcaption) and empty(.//h:img)">A listing holds one code listing and a caption, and no image.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.specification-excerpt.attribute.cite">
    <rule context="h:blockquote[contains-token(@class, 'specification')]">
      <assert id="vocab.specification-excerpt.attribute.cite" role="failure" properties="citation.vocab.specification-excerpt.attribute.cite check.vocab.specification-excerpt.attribute.cite" test="exists(@cite)">`specification-excerpt` (blockquote.specification) carries cite.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.specification-excerpt.labelled">
    <rule context="h:blockquote[contains-token(@class, 'specification')]">
      <assert id="vocab.specification-excerpt.labelled" role="failure" properties="citation.vocab.specification-excerpt.labelled check.vocab.specification-excerpt.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`specification-excerpt` (blockquote.specification) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.bpp.specification.cited">
    <rule context="h:blockquote[contains-token(@class, 'specification')]">
      <assert id="bpp.specification.cited" role="failure" properties="citation.bpp.specification.cited" test="exists(h:p[contains-token(@class, 'source')][last()])">A specification excerpt ends with a source paragraph naming the specification, its version and its section.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.conformance.labelled">
    <rule context="h:aside[contains-token(@class, 'conformance')]">
      <assert id="vocab.conformance.labelled" role="failure" properties="citation.vocab.conformance.labelled check.vocab.conformance.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`conformance` (aside.conformance) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.conformance.heading">
    <rule context="h:aside[contains-token(@class, 'conformance')]">
      <assert id="vocab.conformance.heading" role="failure" properties="citation.vocab.conformance.heading check.vocab.conformance.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`conformance` (aside.conformance) opens with its heading, one of `conformance-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.advanced.labelled">
    <rule context="h:aside[contains-token(@class, 'advanced')]">
      <assert id="vocab.advanced.labelled" role="failure" properties="citation.vocab.advanced.labelled check.vocab.advanced.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`advanced` (aside.advanced) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.advanced.heading">
    <rule context="h:aside[contains-token(@class, 'advanced')]">
      <assert id="vocab.advanced.heading" role="failure" properties="citation.vocab.advanced.heading check.vocab.advanced.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`advanced` (aside.advanced) opens with its heading, one of `advanced-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.specimen.labelled">
    <rule context="h:aside[contains-token(@class, 'specimen')]">
      <assert id="vocab.specimen.labelled" role="failure" properties="citation.vocab.specimen.labelled check.vocab.specimen.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`specimen` (aside.specimen) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.specimen.heading">
    <rule context="h:aside[contains-token(@class, 'specimen')]">
      <assert id="vocab.specimen.heading" role="failure" properties="citation.vocab.specimen.heading check.vocab.specimen.heading" test="empty((h:header/* | *)[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6]) or exists((*[1] | *[1][self::h:header]/*[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6][tokenize(@class) = ('title')])">`specimen` (aside.specimen) opens with its heading, one of `specimen-title`, when it has one.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.heading.sequence">
    <rule context="h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6">
      <assert id="struct.heading.sequence" role="failure" properties="citation.struct.heading.sequence" test="xs:integer(substring(local-name(), 2)) = count(ancestor::h:section | ancestor::h:aside | ancestor::h:nav) and (exists(parent::h:header) or empty(preceding-sibling::*[not(self::h:span[contains-token(@class, 'pagebreak')])]))">A heading's level is the depth of its enclosing sections, and it comes first in its section or its header.</assert>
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
  <pattern id="pattern.struct.spans.nesting">
    <rule context="h:span[@class][not(tokenize(@class) = ('number', 'title'))]">
      <assert id="struct.spans.nesting" role="warning" properties="citation.struct.spans.nesting" test="empty(.//h:span[@class][not(tokenize(@class) = ('label', 'ordinal', 'default'))])">Styled spans do not nest, so each maps to one character style.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.attributes.prohibited">
    <rule context="h:body//*">
      <assert id="struct.attributes.prohibited" role="failure" properties="citation.struct.attributes.prohibited" test="empty(@style) and empty(@title) and not(self::h:style)">No style element or attribute and no title attribute in the body.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.whitespace-paragraph">
    <rule context="h:p | h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6">
      <assert id="struct.whitespace-paragraph" role="warning" properties="citation.struct.whitespace-paragraph" test="normalize-space(.) != '' or exists(.//h:img | .//math:math)">No paragraph or heading is only whitespace.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.fig.img.alt">
    <rule context="h:img">
      <assert id="fig.img.alt" role="failure" properties="citation.fig.img.alt" test="exists(@alt) and (normalize-space(@alt) != '' or @role = 'presentation') and empty(@title) and empty(@aria-label)">Every image has alt; an empty alt only with role presentation; no title or aria-label.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.th.scope">
    <rule context="h:th">
      <assert id="table.th.scope" role="failure" properties="citation.table.th.scope" test="@scope = ('col', 'row', 'colgroup', 'rowgroup')">Every header cell is scoped.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.link.cross-reference.target">
    <rule context="h:a[starts-with(@href, '#')]">
      <assert id="link.cross-reference.target" role="warning" properties="citation.link.cross-reference.target" test="let $t := substring(@href, 2) return empty(//*[@id = $t][self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6])">A cross-reference points at the container, not at the heading inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.semantics.prohibited">
    <rule context="*[@role or @epub:type]">
      <let name="roles" value="map { 'section': ('doc-tip', 'doc-noteref', 'doc-backlink', 'doc-pagebreak'), 'aside': ('doc-notice', 'complementary'), 'li': ('doc-endnote') }"/>
      <let name="types" value="map { 'section': ('noteref', 'pagebreak'), 'aside': ('noteref', 'pagebreak') }"/>
      <assert id="struct.semantics.prohibited" role="warning" properties="citation.struct.semantics.prohibited" test="let $r := $roles(local-name()), $t := $types(local-name()) return empty(tokenize(@role)[. = $r]) and empty(tokenize(@epub:type)[. = $t])">No element carries a role or epub:type the profile prohibits on it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.heading.format">
    <rule context="h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6">
      <assert id="struct.heading.format" role="warning" properties="citation.struct.heading.format" test="(empty(.//text()[normalize-space()]) or exists(.//text()[normalize-space()][empty(ancestor::*[self::h:i or self::h:b or self::h:em or self::h:strong])])) and (exists(following-sibling::*[not(self::h:span[contains-token(@class, 'pagebreak')])]) or exists(parent::h:header/following-sibling::*))">A heading is not wholly italic or bold by inline markup, and has content after it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.heading.as-paragraph">
    <rule context="h:p">
      <let name="classes" value="('title', 'head-a', 'head-b', 'head-c', 'head-d')"/>
      <assert id="struct.heading.as-paragraph" role="failure" properties="citation.struct.heading.as-paragraph" test="empty(tokenize(@class)[. = $classes]) or (@role = 'heading' and exists(@aria-level))">A paragraph does not carry a heading's class unless it stands as a heading deeper than six (role heading, aria-level).</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.list.as-divs">
    <rule context="h:p">
      <let name="markers" value="('^[•◦▪▫‣⁃·*–—\-]\s', '^\(?[0-9]+[.)]\s', '^\(?[a-zA-Z][.)]\s')"/>
      <assert id="struct.list.as-divs" role="failure" properties="citation.struct.list.as-divs" test="exists(ancestor::h:li) or not((some $m in $markers satisfies matches(normalize-space(.), $m)) and (some $m in $markers satisfies matches(normalize-space(following-sibling::*[1][self::h:p]), $m)) and not(some $m in $markers satisfies matches(normalize-space(preceding-sibling::*[1][self::h:p]), $m)))">A run of paragraphs that open with a number or a bullet is a list, not paragraphs.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.title.matches">
    <rule context="/h:html">
      <let name="fixed" value="map { 'cover': 'Cover', 'title-page': 'Title page', 'copyright': 'Copyright', 'dedication': 'Dedication' }"/>
      <assert id="struct.title.matches" role="failure" properties="citation.struct.title.matches" test="let $t := lower-case(replace(string(h:head/h:title), '[^\p{L}\p{N}]', '')), $h := (h:body//(h:h1 | h:h2 | h:h3 | h:h4 | h:h5 | h:h6))[1], $s := (h:body/(h:section | h:nav | h:aside))[1], $f := for $c in tokenize($s/@class) return $fixed($c) return (empty($h) and empty($f)) or $t = lower-case(replace(string($h), '[^\p{L}\p{N}]', '')) or (some $x in $f satisfies $t = lower-case(replace($x, '[^\p{L}\p{N}]', '')))">The document's title is its first heading, or the profile's fixed text for its first section, compared on letters and digits.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.frontmatter.order">
    <rule context="h:section">
      <let name="body" value="('part', 'chapter', 'bodymatter')"/>
      <let name="copyright" value="'front'"/>
      <let name="copyright-page" value="'copyright'"/>
      <let name="order" value="('series-page', 'title-page', 'dedication')"/>
      <assert id="struct.frontmatter.order" role="warning" properties="citation.struct.frontmatter.order" test="let $c := tokenize(@class), $k := ($c[. = $order])[1] return (empty($k) or (let $i := index-of($order, $k)[1] return empty(preceding::h:section[tokenize(@class) = subsequence($order, $i + 1)]))) and (not($c = $copyright-page) or (if ($copyright = 'back') then empty(following::h:section[tokenize(@epub:type) = $body]) else empty(preceding::h:section[tokenize(@epub:type) = $body])))">The front matter is in the profile's order: the series page before the title page, the dedication after it, and the copyright page where the profile places it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.struct.scripts">
    <rule context="*">
      <assert id="struct.scripts" role="warning" properties="citation.struct.scripts" test="not(self::h:script) and empty(@*[starts-with(local-name(), 'on')]) and empty((@href | @src)[matches(normalize-space(.), '^javascript:', 'i')])">A static document has no script: no script element, no event handler attribute and no javascript: address.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.data-vs-layout">
    <rule context="h:table">
      <let name="classes" value="('table')"/>
      <assert id="table.data-vs-layout" role="failure" properties="citation.table.data-vs-layout" test="exists(ancestor::h:figure[tokenize(@class) = $classes]) or (if (@role = ('presentation', 'none')) then empty(.//h:th | h:thead | h:caption) else exists(.//h:th))">A table outside the profile's table figures has header cells, or is marked role presentation and has none.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.rowgroups">
    <rule context="h:table">
      <assert id="table.rowgroups" role="warning" properties="citation.table.rowgroups" test="@role = ('presentation', 'none') or empty(.//h:th) or (exists(h:tbody) and (exists(h:thead) or exists((h:tbody/h:tr)[1]/h:td)))">A data table's header row is in thead, its data rows in tbody.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.skip-link">
    <rule context="h:table">
      <let name="class" value="'table-skip'"/>
      <let name="text" value="'Skip the table'"/>
      <assert id="table.skip-link" role="warning" properties="citation.table.skip-link" test="@role = ('presentation', 'none') or empty(.//h:th) or (let $b := (ancestor::h:figure[1], parent::h:div, .)[1], $a := $b/preceding-sibling::*[1][self::h:p][contains-token(@class, $class)]/h:a[normalize-space(.) = $text][starts-with(@href, '#')] return exists($a) and exists($b/following-sibling::*[1][@id = substring($a[1]/@href, 2)]))">A skip link with the profile's text comes just before a data table and targets the element just after it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.summary">
    <rule context="h:table">
      <let name="header_rows" value="2"/>
      <assert id="table.summary" role="warning" properties="citation.table.summary" test="@role = ('presentation', 'none') or not(exists(.//*[self::h:th or self::h:td][xs:integer((@colspan, 1)[1]) gt 1 or xs:integer((@rowspan, 1)[1]) gt 1]) or count(h:thead/h:tr) ge $header_rows) or exists(h:caption) or (let $f := ancestor::h:figure[1] return exists($f/@aria-details) and exists($f/following-sibling::*[1][self::h:details][@id = $f/@aria-details]))">A complex table (a spanned cell, or more header rows than the profile allows) carries a caption, or its figure a long description.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.note.body.structure">
    <rule context="*[tokenize(@epub:type) = ('footnote', 'endnote') or tokenize(@role) = ('doc-footnote', 'doc-endnote')]">
      <let name="list" value="'list'"/>
      <let name="note" value="'endnote'"/>
      <let name="paragraph" value="'text'"/>
      <assert id="note.body.structure" role="failure" properties="citation.note.body.structure" test="if (tokenize(@epub:type) = 'footnote' or tokenize(@role) = 'doc-footnote') then exists(self::h:aside) else (exists(self::h:li[contains-token(@class, $note)]) and exists(parent::h:ol[contains-token(@class, $list)][parent::h:section]) and exists(h:p) and (every $c in * satisfies exists($c[self::h:p][contains-token(@class, $paragraph)])))">A footnote is an aside; an endnote is an item of the profile's ordered list in its section, holding paragraphs of the note class.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.index.structure">
    <rule context="h:li[tokenize(@epub:type) = 'index-entry'] | h:section[tokenize(@epub:type) = 'index-group']">
      <let name="entries" value="('entry')"/>
      <let name="list" value="'list'"/>
      <assert id="index.structure" role="failure" properties="citation.index.structure" test="if (self::h:section) then (every $c in * satisfies exists($c[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:ul[contains-token(@class, $list)] or self::h:span[contains-token(@class, 'pagebreak')]])) else (exists(parent::h:ul[contains-token(@class, $list)]) and tokenize(@class) = $entries)">Index entries are nested lists, each entry carrying the profile's class for its level; a letter group holds its heading and its list only.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.index.links">
    <rule context="h:a[ancestor::h:section[tokenize(@epub:type) = 'index' or tokenize(@role) = 'doc-index']]">
      <assert id="index.links" role="failure" properties="citation.index.links" test="exists(@href) and empty(@role)">An index locator is a link with no role.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.link.external.wrapped">
    <rule context="h:a[matches(@href, '^https?://', 'i')]">
      <let name="blocked" value="()"/>
      <let name="class" value="'url'"/>
      <assert id="link.external.wrapped" role="warning" properties="citation.link.external.wrapped" test="let $t := normalize-space(.) return (not(matches($t, '^(https?://|www\.)', 'i')) or exists(h:span[contains-token(@class, $class)][normalize-space(.) = $t])) and not(some $h in $blocked satisfies matches(@href, concat('^https?://([^/]*\.)?', replace($h, '\.', '\\.'), '([/:?#]|$)'), 'i'))">An external link whose text is an address wraps it in the profile's class, so a long address can break, and no link goes to a host the profile blocks.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.link.adjacent">
    <rule context="h:a[@href]">
      <assert id="link.adjacent" role="warning" properties="citation.link.adjacent" test="empty(following-sibling::node()[not(self::text()[normalize-space() = ''])][1][self::h:a[@href]])">Two links are not adjacent without text between them.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.fig.details.no-table">
    <rule context="h:details">
      <assert id="fig.details.no-table" role="warning" properties="citation.fig.details.no-table" test="empty(.//h:table[not(@role = ('presentation', 'none'))])">A long description holds no data table; a table belongs in the body.</assert>
    </rule>
  </pattern>
  <properties>
    <property id="citation.vocab.subtitle.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.subtitle.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.subtitle.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.subtitle.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.authors.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.authors.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.label.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.label.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.ordinal.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.ordinal.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.number.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.number.required" role="check">struct.grammar</property>
    <property id="citation.vocab.title-proper.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.title-proper.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pagebreak.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.pagebreak.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pagebreak.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.pagebreak.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pagebreak.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.pagebreak.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.cover.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.cover.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.cover.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.cover.required" role="check">struct.grammar</property>
    <property id="citation.vocab.cover.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.cover.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.cover-image.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.cover-image.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.cover-image.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.cover-image.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.half-title.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.half-title.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.half-title.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.half-title.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.half-title.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.half-title.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.series-page.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.series-page.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.series-page.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.series-page.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.series-page.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.series-page.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.title-page.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.title-page.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.title-page.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.title-page.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.title-page.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.title-page.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.copyright.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.copyright.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.copyright.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.copyright.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.copyright.allowed" role="citation">Book Production Schema vocabulary (structure.allowed)</property>
    <property id="check.vocab.copyright.allowed" role="check">struct.grammar</property>
    <property id="citation.vocab.copyright.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.copyright.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.notice.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.notice.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.notice.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.notice.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.notice.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.notice.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.notice.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.notice.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.cip.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.cip.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.cip.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.cip.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.colophon.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.colophon.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.colophon.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.colophon.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.colophon.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.colophon.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.colophon.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.colophon.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.dedication.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.dedication.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.dedication.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.dedication.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.dedication.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.dedication.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.dedication.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.dedication.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.epigraph.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.epigraph.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.epigraph.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.epigraph.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.epigraph.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.epigraph.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.epigraph.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.epigraph.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.epigraph-credits.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.epigraph-credits.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.epigraph-credits.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.epigraph-credits.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.endorsements.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.endorsements.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.endorsements.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.endorsements.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.endorsements.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.endorsements.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.endorsement-credits.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.endorsement-credits.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.endorsement-credits.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.endorsement-credits.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.foreword.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.foreword.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.foreword.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.foreword.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.foreword.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.foreword.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.foreword.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.foreword.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.preface.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.preface.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.preface.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.preface.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.preface.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.preface.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.preface.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.preface.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.acknowledgements.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.acknowledgements.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.acknowledgements.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.acknowledgements.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.acknowledgements.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.acknowledgements.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.acknowledgements.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.acknowledgements.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.introduction.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.introduction.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.introduction.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.introduction.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.introduction.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.introduction.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.introduction.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.introduction.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.prologue.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.prologue.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.prologue.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.prologue.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.prologue.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.prologue.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.prologue.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.prologue.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.contributors.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.contributors.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.contributors.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.contributors.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.contributors.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.contributors.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.about-the-author.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.about-the-author.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.about-the-author.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.about-the-author.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.about-the-author.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.about-the-author.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.abbreviations.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.abbreviations.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.abbreviations.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.abbreviations.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.abbreviations.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.abbreviations.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.abbreviations.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.abbreviations.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.chronology.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.chronology.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chronology.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.chronology.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.chronology.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.chronology.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.front-matter.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.front-matter.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.front-matter.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.front-matter.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.front-matter.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.front-matter.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.toc.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.toc.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.toc.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.toc.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.toc.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.toc.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.toc.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.toc.required" role="check">struct.grammar</property>
    <property id="citation.vocab.toc.allowed" role="citation">Book Production Schema vocabulary (structure.allowed)</property>
    <property id="check.vocab.toc.allowed" role="check">struct.grammar</property>
    <property id="citation.vocab.toc.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.toc.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.loi.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.loi.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.loi.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.loi.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.loi.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.loi.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.lot.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.lot.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.lot.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.lot.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.lot.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.lot.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.loa.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.loa.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.loa.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.loa.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.loa.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.loa.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.lov.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.lov.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.lov.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.lov.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.lov.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.lov.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.part.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.part.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.part.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.part.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.part.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.part.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.part.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.part.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.part-toc.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.part-toc.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.part-toc.allowed" role="citation">Book Production Schema vocabulary (structure.allowed)</property>
    <property id="check.vocab.part-toc.allowed" role="check">struct.grammar</property>
    <property id="citation.vocab.part-toc.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.part-toc.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.chapter.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.chapter.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.chapter.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.chapter.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.chapter.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.chapter.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.conclusion.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.conclusion.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.conclusion.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.conclusion.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.conclusion.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.conclusion.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.conclusion.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.conclusion.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.epilogue.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.epilogue.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.epilogue.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.epilogue.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.epilogue.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.epilogue.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.epilogue.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.epilogue.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.afterword.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.afterword.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.afterword.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.afterword.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.afterword.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.afterword.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.afterword.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.afterword.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.section.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.section.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.section.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.section.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.chapter-endnotes.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.chapter-endnotes.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter-endnotes.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.chapter-endnotes.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter-endnotes.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.chapter-endnotes.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.chapter-endnotes.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.chapter-endnotes.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.chapter-references.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.chapter-references.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter-references.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.chapter-references.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter-references.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.chapter-references.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.chapter-references.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.chapter-references.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.questions.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.questions.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.questions.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.questions.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.questions.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.questions.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.review.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.review.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.review.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.review.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.summary.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.summary.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.summary.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.summary.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.further-reading.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.further-reading.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.further-reading.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.further-reading.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.appendix.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.appendix.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.appendix.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.appendix.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.appendix.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.appendix.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.appendix.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.appendix.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.endnotes.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.endnotes.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.endnotes.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.endnotes.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.endnotes.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.endnotes.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.endnotes.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.endnotes.required" role="check">struct.grammar</property>
    <property id="citation.vocab.endnotes.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.endnotes.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.endnote.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.endnote.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.glossary.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.glossary.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.glossary.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.glossary.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.glossary.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.glossary.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.glossary.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.glossary.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.glossary-term.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.glossary-term.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.glossary-definition.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.glossary-definition.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.bibliography.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.bibliography.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.bibliography.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.bibliography.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.bibliography.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.bibliography.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.bibliography.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.bibliography.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.bibliography-entry.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.bibliography-entry.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.answers.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.answers.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.answers.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.answers.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.answers.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.answers.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.index.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.index.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.index.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.index.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.index.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.index.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.index.allowed" role="citation">Book Production Schema vocabulary (structure.allowed)</property>
    <property id="check.vocab.index.allowed" role="check">struct.grammar</property>
    <property id="citation.vocab.index.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.index.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.index-group.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.index-group.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.index-group.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.index-group.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.index-group.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.index-group.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.index-entry.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.index-entry.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.back-matter.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.back-matter.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.back-matter.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.back-matter.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.back-matter.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.back-matter.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.box.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.box.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.box.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.box.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.tip.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.tip.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.tip.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.tip.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.tip.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.tip.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.tip.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.tip.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.notice-box.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.notice-box.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.notice-box.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.notice-box.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.notice-box.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.notice-box.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.notice-box.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.notice-box.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.warning.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.warning.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.warning.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.warning.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.warning.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.warning.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.learning-objectives.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.learning-objectives.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.learning-objectives.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.learning-objectives.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.learning-objectives.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.learning-objectives.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.learning-outcomes.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.learning-outcomes.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.learning-outcomes.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.learning-outcomes.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.learning-outcomes.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.learning-outcomes.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.practice.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.practice.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.practice.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.practice.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.practice.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.practice.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.case-study.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.case-study.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.case-study.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.case-study.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.case-study.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.case-study.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.footnote.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.footnote.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.footnote.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.footnote.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.footnote.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.footnote.heading" role="check">struct.heading.sequence</property>
    <property id="citation.note.backlink" role="citation">DPUB-ARIA 1.1 doc-backlink; DAISY Knowledge Base html/notes</property>
    <property id="citation.vocab.pullquote.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.pullquote.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pullquote.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.pullquote.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pullquote.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.pullquote.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.pullquote.heading" role="citation">Book Production Schema vocabulary (structure.heading)</property>
    <property id="check.vocab.pullquote.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.poetry-credits.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.poetry-credits.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.poetry-credits.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.poetry-credits.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.source.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.source.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.source.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.source.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.columns.allowed" role="citation">Book Production Schema vocabulary (structure.allowed)</property>
    <property id="check.vocab.columns.allowed" role="check">struct.grammar</property>
    <property id="citation.vocab.figure.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.figure.required" role="check">struct.grammar</property>
    <property id="citation.vocab.figure.nav" role="citation">EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc</property>
    <property id="check.vocab.figure.nav" role="check">nav.loi-lot.required</property>
    <property id="citation.fig.figure.structure" role="citation">DAISY Knowledge Base html/figures; HTML figure element</property>
    <property id="citation.vocab.figure-credits.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.figure-credits.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.figure-credits.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.figure-credits.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.fig.details.pairing" role="citation">WAI-ARIA 1.2 aria-details; DAISY Knowledge Base html/images</property>
    <property id="citation.vocab.table-figure.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.table-figure.required" role="check">struct.grammar</property>
    <property id="citation.vocab.table-figure.nav" role="citation">EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc</property>
    <property id="check.vocab.table-figure.nav" role="check">nav.loi-lot.required</property>
    <property id="citation.table.caption" role="citation">EPUB Structural Semantics Vocabulary lot; DAISY Knowledge Base navigation/toc</property>
    <property id="citation.vocab.table-credits.attribute.epub-type" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.table-credits.attribute.epub-type" role="check">struct.semantics.required</property>
    <property id="citation.vocab.table-credits.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.table-credits.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.table.wrapper" role="citation">DAISY Knowledge Base html/tables; WCAG 2.2 2.1.1</property>
    <property id="citation.vocab.table.attribute.role" role="citation">WAI-ARIA 1.2; DPUB-ARIA 1.1 §4</property>
    <property id="check.vocab.table.attribute.role" role="check">struct.semantics.required</property>
    <property id="citation.vocab.header-cell.attribute.scope" role="citation">WCAG 2.2 1.3.1; DAISY Knowledge Base html/tables</property>
    <property id="check.vocab.header-cell.attribute.scope" role="check">struct.semantics.required</property>
    <property id="citation.av.audio.transcript" role="citation">WCAG 2.2 SC 1.2.1 (audio-only, prerecorded); EPUB 3.3 §3.2 (core media types)</property>
    <property id="citation.av.video.captions" role="citation">WCAG 2.2 SC 1.2.2 (captions, prerecorded), SC 1.2.3 (audio description or media alternative)</property>
    <property id="citation.av.transcript.pairing" role="citation">WCAG 2.2 SC 1.2.1, SC 1.2.3 (media alternative); WAI-ARIA 1.2 aria-details</property>
    <property id="citation.note.ref.role" role="citation">DPUB-ARIA 1.1 doc-noteref; DAISY Knowledge Base html/notes</property>
    <property id="citation.vocab.language.attribute.lang" role="citation">BCP 47; WCAG 2.2 3.1.2; EPUB 3.3 Content Documents §2.4.3</property>
    <property id="check.vocab.language.attribute.lang" role="check">struct.semantics.required</property>
    <property id="citation.struct.lang.spans" role="citation">WCAG 2.2 3.1.2; DAISY Knowledge Base html/lang</property>
    <property id="citation.vocab.right-to-left.attribute.dir" role="citation">Book Production Schema vocabulary (attributes)</property>
    <property id="check.vocab.right-to-left.attribute.dir" role="check">struct.semantics.required</property>
    <property id="citation.struct.dir" role="citation">WCAG 2.2 1.3.2; DAISY Knowledge Base html/dir</property>
    <property id="citation.bpp.listing.language" role="citation">Book Production Press style guide (README.md, Code)</property>
    <property id="citation.vocab.listing.required" role="citation">Book Production Schema vocabulary (structure.required)</property>
    <property id="check.vocab.listing.required" role="check">struct.grammar</property>
    <property id="citation.vocab.listing.nav" role="citation">EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc</property>
    <property id="check.vocab.listing.nav" role="check">nav.loi-lot.required</property>
    <property id="citation.bpp.listing.structure" role="citation">Book Production Press style guide (README.md, Code); HTML figure element</property>
    <property id="citation.vocab.specification-excerpt.attribute.cite" role="citation">Book Production Schema vocabulary (attributes)</property>
    <property id="check.vocab.specification-excerpt.attribute.cite" role="check">struct.semantics.required</property>
    <property id="citation.vocab.specification-excerpt.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.specification-excerpt.labelled" role="check">struct.section.labelled</property>
    <property id="citation.bpp.specification.cited" role="citation">Book Production Press style guide (README.md, Quotation)</property>
    <property id="citation.vocab.conformance.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.conformance.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.conformance.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.conformance.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.advanced.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.advanced.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.advanced.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.advanced.heading" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.specimen.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.specimen.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.specimen.heading" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.specimen.heading" role="check">struct.heading.sequence</property>
    <property id="citation.struct.heading.sequence" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="citation.struct.heading.one-per-section" role="citation">DAISY Knowledge Base html/headings, html/sections</property>
    <property id="citation.struct.aside.label-unique" role="citation">WCAG 2.2 2.4.6; DAISY Knowledge Base html/asides</property>
    <property id="citation.struct.lang.document" role="citation">EPUB 3.3 Content Documents §2.4.3; WCAG 2.2 3.1.1</property>
    <property id="citation.struct.spans.nesting" role="citation">Book Production Schema vocabulary §1 (lossless round trip to character styles)</property>
    <property id="citation.struct.attributes.prohibited" role="citation">DAISY Knowledge Base css; WCAG 2.2 1.3.1</property>
    <property id="citation.struct.whitespace-paragraph" role="citation">DAISY Knowledge Base html/paragraphs</property>
    <property id="citation.fig.img.alt" role="citation">WCAG 2.2 1.1.1; DAISY Knowledge Base html/images</property>
    <property id="citation.table.th.scope" role="citation">WCAG 2.2 1.3.1 (H63); DAISY Knowledge Base html/tables</property>
    <property id="citation.link.cross-reference.target" role="citation">DAISY Knowledge Base html/links</property>
    <property id="citation.struct.semantics.prohibited" role="citation">ARIA in HTML (W3C Recommendation), allowed roles per element (no doc-tip on a section, no doc-notice on an aside, no implicit role restated); DPUB-ARIA 1.1 (doc-endnote deprecated); EPUB 3 Structural Semantics Vocabulary 1.1 (noteref, pagebreak); DAISY Knowledge Base html/roles</property>
    <property id="citation.struct.heading.format" role="citation">WCAG 2.2 1.3.1 (presentation is not structure); DAISY Knowledge Base html/headings</property>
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
