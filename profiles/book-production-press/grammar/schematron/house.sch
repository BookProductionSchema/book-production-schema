<?xml version="1.0" encoding="UTF-8"?>
<!-- Generated from book-production-press 0.2.0 by `pubstandard grammar-schematron`; the profile is the source, and the next release regenerates this file. -->
<schema xmlns="http://purl.oclc.org/dsdl/schematron" queryBinding="xslt3">
  <title>book-production-press 0.2.0</title>
  <ns prefix="h" uri="http://www.w3.org/1999/xhtml"/>
  <ns prefix="epub" uri="http://www.idpf.org/2007/ops"/>
  <ns prefix="bps" uri="https://bookproductionschema.org/ns"/>
  <ns prefix="m" uri="http://www.w3.org/1998/Math/MathML"/>
  <ns prefix="xs" uri="http://www.w3.org/2001/XMLSchema"/>
  <pattern id="pattern.vocab.subtitle.meaning">
    <rule context="h:p[contains-token(@class, 'subtitle')]">
      <assert id="vocab.subtitle.meaning" role="failure" properties="citation.vocab.subtitle.meaning check.vocab.subtitle.meaning" test="contains-token(@epub:type, 'subtitle') and contains-token(@role, 'doc-subtitle')">`subtitle` (p.subtitle) carries epub:type `subtitle` and role `doc-subtitle`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.authors.meaning">
    <rule context="h:p[contains-token(@class, 'authors')]">
      <assert id="vocab.authors.meaning" role="failure" properties="citation.vocab.authors.meaning check.vocab.authors.meaning" test="contains-token(@epub:type, 'contributors')">`authors` (p.authors) carries epub:type `contributors`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.label.meaning">
    <rule context="h:span[contains-token(@class, 'label')]">
      <assert id="vocab.label.meaning" role="failure" properties="citation.vocab.label.meaning check.vocab.label.meaning" test="contains-token(@epub:type, 'label')">`label` (span.label) carries epub:type `label`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.ordinal.meaning">
    <rule context="h:span[contains-token(@class, 'ordinal')]">
      <assert id="vocab.ordinal.meaning" role="failure" properties="citation.vocab.ordinal.meaning check.vocab.ordinal.meaning" test="contains-token(@epub:type, 'ordinal')">`ordinal` (span.ordinal) carries epub:type `ordinal`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.number.required-children">
    <rule context="h:span[contains-token(@class, 'number')]">
      <assert id="vocab.number.required-children" role="failure" properties="citation.vocab.number.required-children check.vocab.number.required-children" test="exists(descendant::*[self::h:span[contains-token(@class, 'ordinal')]])">`number` (span.number) contains `ordinal`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-proper.meaning">
    <rule context="h:span[contains-token(@class, 'title')]">
      <assert id="vocab.title-proper.meaning" role="failure" properties="citation.vocab.title-proper.meaning check.vocab.title-proper.meaning" test="contains-token(@epub:type, 'title')">`title-proper` (span.title) carries epub:type `title`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pagebreak.meaning">
    <rule context="h:span[contains-token(@class, 'pagebreak')]">
      <assert id="vocab.pagebreak.meaning" role="warning" properties="citation.vocab.pagebreak.meaning check.vocab.pagebreak.meaning" test="contains-token(@epub:type, 'pagebreak') and contains-token(@role, 'doc-pagebreak')">`pagebreak` (span.pagebreak) carries epub:type `pagebreak` and role `doc-pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pagebreak.labelled">
    <rule context="h:span[contains-token(@class, 'pagebreak')]">
      <assert id="vocab.pagebreak.labelled" role="warning" properties="citation.vocab.pagebreak.labelled check.vocab.pagebreak.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`pagebreak` (span.pagebreak) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover.required-children">
    <rule context="h:section[contains-token(@class, 'cover')]">
      <assert id="vocab.cover.required-children" role="failure" properties="citation.vocab.cover.required-children check.vocab.cover.required-children" test="exists(descendant::*[self::h:img[contains-token(@class, 'cover')]])">`cover` (section.cover) contains `cover-image`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover.labelled">
    <rule context="h:section[contains-token(@class, 'cover')]">
      <assert id="vocab.cover.labelled" role="failure" properties="citation.vocab.cover.labelled check.vocab.cover.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`cover` (section.cover) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cover-image.meaning">
    <rule context="h:img[contains-token(@class, 'cover')]">
      <assert id="vocab.cover-image.meaning" role="failure" properties="citation.vocab.cover-image.meaning check.vocab.cover-image.meaning" test="contains-token(@epub:type, 'cover') and contains-token(@role, 'doc-cover')">`cover-image` (img.cover) carries epub:type `cover` and role `doc-cover`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.half-title.meaning">
    <rule context="h:section[contains-token(@class, 'half-title')]">
      <assert id="vocab.half-title.meaning" role="failure" properties="citation.vocab.half-title.meaning check.vocab.half-title.meaning" test="contains-token(@epub:type, 'halftitlepage')">`half-title` (section.half-title) carries epub:type `halftitlepage`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.half-title.labelled">
    <rule context="h:section[contains-token(@class, 'half-title')]">
      <assert id="vocab.half-title.labelled" role="failure" properties="citation.vocab.half-title.labelled check.vocab.half-title.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`half-title` (section.half-title) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.series-page.meaning">
    <rule context="h:section[contains-token(@class, 'series-page')]">
      <assert id="vocab.series-page.meaning" role="failure" properties="citation.vocab.series-page.meaning check.vocab.series-page.meaning" test="contains-token(@epub:type, 'seriespage')">`series-page` (section.series-page) carries epub:type `seriespage`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.series-page.labelled">
    <rule context="h:section[contains-token(@class, 'series-page')]">
      <assert id="vocab.series-page.labelled" role="failure" properties="citation.vocab.series-page.labelled check.vocab.series-page.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`series-page` (section.series-page) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-page.meaning">
    <rule context="h:section[contains-token(@class, 'title-page')]">
      <assert id="vocab.title-page.meaning" role="failure" properties="citation.vocab.title-page.meaning check.vocab.title-page.meaning" test="contains-token(@epub:type, 'titlepage')">`title-page` (section.title-page) carries epub:type `titlepage`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.title-page.labelled">
    <rule context="h:section[contains-token(@class, 'title-page')]">
      <assert id="vocab.title-page.labelled" role="failure" properties="citation.vocab.title-page.labelled check.vocab.title-page.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`title-page` (section.title-page) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.meaning">
    <rule context="h:section[contains-token(@class, 'copyright')]">
      <assert id="vocab.copyright.meaning" role="failure" properties="citation.vocab.copyright.meaning check.vocab.copyright.meaning" test="contains-token(@epub:type, 'copyright-page')">`copyright` (section.copyright) carries epub:type `copyright-page`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.allowed-children">
    <rule context="h:section[contains-token(@class, 'copyright')]">
      <assert id="vocab.copyright.allowed-children" role="failure" properties="citation.vocab.copyright.allowed-children check.vocab.copyright.allowed-children" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:figcaption] or $c[self::h:p[contains-token(@class, 'text')] or self::h:p[contains-token(@class, 'head')] or self::h:p[contains-token(@class, 'break')] or self::h:section[contains-token(@class, 'notice')] or self::h:section[contains-token(@class, 'cip')] or self::h:section[contains-token(@class, 'colophon')] or self::h:div[contains-token(@class, 'columns')] or self::h:span[contains-token(@class, 'pagebreak')]])">`copyright` (section.copyright) holds only `copyright-text` or `copyright-head` or `copyright-break` or `notice` or `cip` or `colophon` or `columns` or `pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.copyright.labelled">
    <rule context="h:section[contains-token(@class, 'copyright')]">
      <assert id="vocab.copyright.labelled" role="failure" properties="citation.vocab.copyright.labelled check.vocab.copyright.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`copyright` (section.copyright) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice.meaning">
    <rule context="h:section[contains-token(@class, 'notice')]">
      <assert id="vocab.notice.meaning" role="failure" properties="citation.vocab.notice.meaning check.vocab.notice.meaning" test="contains-token(@epub:type, 'notice') and contains-token(@role, 'doc-notice')">`notice` (section.notice) carries epub:type `notice` and role `doc-notice`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice.parents">
    <rule context="h:section[contains-token(@class, 'notice')]">
      <assert id="vocab.notice.parents" role="failure" properties="citation.vocab.notice.parents check.vocab.notice.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'copyright')]])">`notice` (section.notice) sits directly inside `copyright`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice.labelled">
    <rule context="h:section[contains-token(@class, 'notice')]">
      <assert id="vocab.notice.labelled" role="failure" properties="citation.vocab.notice.labelled check.vocab.notice.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`notice` (section.notice) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cip.parents">
    <rule context="h:section[contains-token(@class, 'cip')]">
      <assert id="vocab.cip.parents" role="failure" properties="citation.vocab.cip.parents check.vocab.cip.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'copyright')]])">`cip` (section.cip) sits directly inside `copyright`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.cip.labelled">
    <rule context="h:section[contains-token(@class, 'cip')]">
      <assert id="vocab.cip.labelled" role="failure" properties="citation.vocab.cip.labelled check.vocab.cip.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`cip` (section.cip) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.colophon.meaning">
    <rule context="h:section[contains-token(@class, 'colophon')]">
      <assert id="vocab.colophon.meaning" role="failure" properties="citation.vocab.colophon.meaning check.vocab.colophon.meaning" test="contains-token(@epub:type, 'colophon') and contains-token(@role, 'doc-colophon')">`colophon` (section.colophon) carries epub:type `colophon` and role `doc-colophon`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.colophon.parents">
    <rule context="h:section[contains-token(@class, 'colophon')]">
      <assert id="vocab.colophon.parents" role="failure" properties="citation.vocab.colophon.parents check.vocab.colophon.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'copyright')]])">`colophon` (section.colophon) sits directly inside `copyright`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.colophon.labelled">
    <rule context="h:section[contains-token(@class, 'colophon')]">
      <assert id="vocab.colophon.labelled" role="failure" properties="citation.vocab.colophon.labelled check.vocab.colophon.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`colophon` (section.colophon) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.dedication.meaning">
    <rule context="h:section[contains-token(@class, 'dedication')]">
      <assert id="vocab.dedication.meaning" role="failure" properties="citation.vocab.dedication.meaning check.vocab.dedication.meaning" test="contains-token(@epub:type, 'dedication') and contains-token(@role, 'doc-dedication')">`dedication` (section.dedication) carries epub:type `dedication` and role `doc-dedication`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.dedication.labelled">
    <rule context="h:section[contains-token(@class, 'dedication')]">
      <assert id="vocab.dedication.labelled" role="failure" properties="citation.vocab.dedication.labelled check.vocab.dedication.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`dedication` (section.dedication) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epigraph.meaning">
    <rule context="h:section[contains-token(@class, 'epigraph')]">
      <assert id="vocab.epigraph.meaning" role="failure" properties="citation.vocab.epigraph.meaning check.vocab.epigraph.meaning" test="contains-token(@epub:type, 'epigraph') and contains-token(@role, 'doc-epigraph')">`epigraph` (section.epigraph) carries epub:type `epigraph` and role `doc-epigraph`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epigraph.labelled">
    <rule context="h:section[contains-token(@class, 'epigraph')]">
      <assert id="vocab.epigraph.labelled" role="failure" properties="citation.vocab.epigraph.labelled check.vocab.epigraph.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`epigraph` (section.epigraph) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epigraph-credits.meaning">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::*[contains-token(@class, 'epigraph')]]">
      <assert id="vocab.epigraph-credits.meaning" role="failure" properties="citation.vocab.epigraph-credits.meaning check.vocab.epigraph-credits.meaning" test="contains-token(@epub:type, 'credits') and contains-token(@role, 'doc-credits')">`epigraph-credits` (p.credits) carries epub:type `credits` and role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endorsements.meaning">
    <rule context="h:section[contains-token(@class, 'endorsements')]">
      <assert id="vocab.endorsements.meaning" role="failure" properties="citation.vocab.endorsements.meaning check.vocab.endorsements.meaning" test="contains-token(@epub:type, 'frontmatter')">`endorsements` (section.endorsements) carries epub:type `frontmatter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endorsements.labelled">
    <rule context="h:section[contains-token(@class, 'endorsements')]">
      <assert id="vocab.endorsements.labelled" role="failure" properties="citation.vocab.endorsements.labelled check.vocab.endorsements.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`endorsements` (section.endorsements) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endorsement-credits.meaning">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::*[contains-token(@class, 'endorsements')]]">
      <assert id="vocab.endorsement-credits.meaning" role="failure" properties="citation.vocab.endorsement-credits.meaning check.vocab.endorsement-credits.meaning" test="contains-token(@epub:type, 'credits') and contains-token(@role, 'doc-credits')">`endorsement-credits` (p.credits) carries epub:type `credits` and role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.foreword.meaning">
    <rule context="h:section[contains-token(@class, 'foreword')]">
      <assert id="vocab.foreword.meaning" role="failure" properties="citation.vocab.foreword.meaning check.vocab.foreword.meaning" test="contains-token(@epub:type, 'foreword') and contains-token(@role, 'doc-foreword')">`foreword` (section.foreword) carries epub:type `foreword` and role `doc-foreword`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.foreword.labelled">
    <rule context="h:section[contains-token(@class, 'foreword')]">
      <assert id="vocab.foreword.labelled" role="failure" properties="citation.vocab.foreword.labelled check.vocab.foreword.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`foreword` (section.foreword) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.preface.meaning">
    <rule context="h:section[contains-token(@class, 'preface')]">
      <assert id="vocab.preface.meaning" role="failure" properties="citation.vocab.preface.meaning check.vocab.preface.meaning" test="contains-token(@epub:type, 'preface') and contains-token(@role, 'doc-preface')">`preface` (section.preface) carries epub:type `preface` and role `doc-preface`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.preface.labelled">
    <rule context="h:section[contains-token(@class, 'preface')]">
      <assert id="vocab.preface.labelled" role="failure" properties="citation.vocab.preface.labelled check.vocab.preface.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`preface` (section.preface) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.acknowledgements.meaning">
    <rule context="h:section[contains-token(@class, 'acknowledgements')]">
      <assert id="vocab.acknowledgements.meaning" role="failure" properties="citation.vocab.acknowledgements.meaning check.vocab.acknowledgements.meaning" test="contains-token(@epub:type, 'acknowledgments') and contains-token(@role, 'doc-acknowledgments')">`acknowledgements` (section.acknowledgements) carries epub:type `acknowledgments` and role `doc-acknowledgments`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.acknowledgements.labelled">
    <rule context="h:section[contains-token(@class, 'acknowledgements')]">
      <assert id="vocab.acknowledgements.labelled" role="failure" properties="citation.vocab.acknowledgements.labelled check.vocab.acknowledgements.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`acknowledgements` (section.acknowledgements) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.meaning">
    <rule context="h:section[contains-token(@class, 'introduction')]">
      <assert id="vocab.introduction.meaning" role="failure" properties="citation.vocab.introduction.meaning check.vocab.introduction.meaning" test="contains-token(@epub:type, 'introduction') and contains-token(@role, 'doc-introduction')">`introduction` (section.introduction) carries epub:type `introduction` and role `doc-introduction`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.introduction.labelled">
    <rule context="h:section[contains-token(@class, 'introduction')]">
      <assert id="vocab.introduction.labelled" role="failure" properties="citation.vocab.introduction.labelled check.vocab.introduction.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`introduction` (section.introduction) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.prologue.meaning">
    <rule context="h:section[contains-token(@class, 'prologue')]">
      <assert id="vocab.prologue.meaning" role="failure" properties="citation.vocab.prologue.meaning check.vocab.prologue.meaning" test="contains-token(@epub:type, 'prologue') and contains-token(@role, 'doc-prologue')">`prologue` (section.prologue) carries epub:type `prologue` and role `doc-prologue`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.prologue.labelled">
    <rule context="h:section[contains-token(@class, 'prologue')]">
      <assert id="vocab.prologue.labelled" role="failure" properties="citation.vocab.prologue.labelled check.vocab.prologue.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`prologue` (section.prologue) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.contributors.meaning">
    <rule context="h:section[contains-token(@class, 'contributors')]">
      <assert id="vocab.contributors.meaning" role="failure" properties="citation.vocab.contributors.meaning check.vocab.contributors.meaning" test="contains-token(@epub:type, 'contributors')">`contributors` (section.contributors) carries epub:type `contributors`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.contributors.labelled">
    <rule context="h:section[contains-token(@class, 'contributors')]">
      <assert id="vocab.contributors.labelled" role="failure" properties="citation.vocab.contributors.labelled check.vocab.contributors.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`contributors` (section.contributors) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.about-the-author.meaning">
    <rule context="h:section[contains-token(@class, 'about-the-author')]">
      <assert id="vocab.about-the-author.meaning" role="failure" properties="citation.vocab.about-the-author.meaning check.vocab.about-the-author.meaning" test="contains-token(@epub:type, 'contributors')">`about-the-author` (section.about-the-author) carries epub:type `contributors`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.about-the-author.labelled">
    <rule context="h:section[contains-token(@class, 'about-the-author')]">
      <assert id="vocab.about-the-author.labelled" role="failure" properties="citation.vocab.about-the-author.labelled check.vocab.about-the-author.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`about-the-author` (section.about-the-author) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.abbreviations.meaning">
    <rule context="h:section[contains-token(@class, 'abbreviations')]">
      <assert id="vocab.abbreviations.meaning" role="failure" properties="citation.vocab.abbreviations.meaning check.vocab.abbreviations.meaning" test="contains-token(@epub:type, 'glossary') and contains-token(@role, 'doc-glossary')">`abbreviations` (section.abbreviations) carries epub:type `glossary` and role `doc-glossary`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.abbreviations.labelled">
    <rule context="h:section[contains-token(@class, 'abbreviations')]">
      <assert id="vocab.abbreviations.labelled" role="failure" properties="citation.vocab.abbreviations.labelled check.vocab.abbreviations.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`abbreviations` (section.abbreviations) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chronology.meaning">
    <rule context="h:section[contains-token(@class, 'chronology')]">
      <assert id="vocab.chronology.meaning" role="failure" properties="citation.vocab.chronology.meaning check.vocab.chronology.meaning" test="contains-token(@epub:type, 'frontmatter')">`chronology` (section.chronology) carries epub:type `frontmatter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chronology.labelled">
    <rule context="h:section[contains-token(@class, 'chronology')]">
      <assert id="vocab.chronology.labelled" role="failure" properties="citation.vocab.chronology.labelled check.vocab.chronology.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`chronology` (section.chronology) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.front-matter.meaning">
    <rule context="h:section[contains-token(@class, 'front-matter')]">
      <assert id="vocab.front-matter.meaning" role="failure" properties="citation.vocab.front-matter.meaning check.vocab.front-matter.meaning" test="contains-token(@epub:type, 'frontmatter')">`front-matter` (section.front-matter) carries epub:type `frontmatter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.front-matter.labelled">
    <rule context="h:section[contains-token(@class, 'front-matter')]">
      <assert id="vocab.front-matter.labelled" role="failure" properties="citation.vocab.front-matter.labelled check.vocab.front-matter.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`front-matter` (section.front-matter) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.meaning">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.meaning" role="failure" properties="citation.vocab.toc.meaning check.vocab.toc.meaning" test="contains-token(@epub:type, 'toc') and contains-token(@role, 'doc-toc')">`toc` (nav.toc) carries epub:type `toc` and role `doc-toc`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.required-children">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.required-children" role="failure" properties="citation.vocab.toc.required-children check.vocab.toc.required-children" test="exists(descendant::*[self::h:ol[contains-token(@class, 'list')][ancestor::*[contains-token(@class, 'toc')]]])">`toc` (nav.toc) contains `toc-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.allowed-children">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.allowed-children" role="failure" properties="citation.vocab.toc.allowed-children check.vocab.toc.allowed-children" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:figcaption] or $c[self::h:ol[contains-token(@class, 'list')]])">`toc` (nav.toc) holds only `toc-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc.labelled">
    <rule context="h:nav[contains-token(@class, 'toc')]">
      <assert id="vocab.toc.labelled" role="failure" properties="citation.vocab.toc.labelled check.vocab.toc.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`toc` (nav.toc) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.toc-list.parents">
    <rule context="h:ol[contains-token(@class, 'list')][ancestor::*[contains-token(@class, 'toc')]]">
      <assert id="vocab.toc-list.parents" role="failure" properties="citation.vocab.toc-list.parents check.vocab.toc-list.parents" test="exists(parent::*[self::h:nav[contains-token(@class, 'toc')] or self::h:nav[contains-token(@class, 'part-toc')]])">`toc-list` (ol.list) sits directly inside `toc` or `part-toc`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loi.meaning">
    <rule context="h:nav[contains-token(@class, 'loi')]">
      <assert id="vocab.loi.meaning" role="failure" properties="citation.vocab.loi.meaning check.vocab.loi.meaning" test="contains-token(@epub:type, 'loi')">`loi` (nav.loi) carries epub:type `loi`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loi.labelled">
    <rule context="h:nav[contains-token(@class, 'loi')]">
      <assert id="vocab.loi.labelled" role="failure" properties="citation.vocab.loi.labelled check.vocab.loi.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`loi` (nav.loi) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lot.meaning">
    <rule context="h:nav[contains-token(@class, 'lot')]">
      <assert id="vocab.lot.meaning" role="failure" properties="citation.vocab.lot.meaning check.vocab.lot.meaning" test="contains-token(@epub:type, 'lot')">`lot` (nav.lot) carries epub:type `lot`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lot.labelled">
    <rule context="h:nav[contains-token(@class, 'lot')]">
      <assert id="vocab.lot.labelled" role="failure" properties="citation.vocab.lot.labelled check.vocab.lot.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`lot` (nav.lot) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loa.meaning">
    <rule context="h:nav[contains-token(@class, 'loa')]">
      <assert id="vocab.loa.meaning" role="failure" properties="citation.vocab.loa.meaning check.vocab.loa.meaning" test="contains-token(@epub:type, 'loa')">`loa` (nav.loa) carries epub:type `loa`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.loa.labelled">
    <rule context="h:nav[contains-token(@class, 'loa')]">
      <assert id="vocab.loa.labelled" role="failure" properties="citation.vocab.loa.labelled check.vocab.loa.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`loa` (nav.loa) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lov.meaning">
    <rule context="h:nav[contains-token(@class, 'lov')]">
      <assert id="vocab.lov.meaning" role="failure" properties="citation.vocab.lov.meaning check.vocab.lov.meaning" test="contains-token(@epub:type, 'lov')">`lov` (nav.lov) carries epub:type `lov`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.lov.labelled">
    <rule context="h:nav[contains-token(@class, 'lov')]">
      <assert id="vocab.lov.labelled" role="failure" properties="citation.vocab.lov.labelled check.vocab.lov.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`lov` (nav.lov) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part.meaning">
    <rule context="h:section[contains-token(@class, 'part')]">
      <assert id="vocab.part.meaning" role="failure" properties="citation.vocab.part.meaning check.vocab.part.meaning" test="contains-token(@epub:type, 'part') and contains-token(@role, 'doc-part')">`part` (section.part) carries epub:type `part` and role `doc-part`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part.heading-level">
    <rule context="h:section[contains-token(@class, 'part')]">
      <assert id="vocab.part.heading-level" role="failure" properties="citation.vocab.part.heading-level check.vocab.part.heading-level" test="exists((h:h1 | h:header/h:h1)[contains-token(@class, 'title')])">`part` (section.part) has an h1 heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part.labelled">
    <rule context="h:section[contains-token(@class, 'part')]">
      <assert id="vocab.part.labelled" role="failure" properties="citation.vocab.part.labelled check.vocab.part.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`part` (section.part) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part-toc.parents">
    <rule context="h:nav[contains-token(@class, 'part-toc')]">
      <assert id="vocab.part-toc.parents" role="failure" properties="citation.vocab.part-toc.parents check.vocab.part-toc.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'part')]])">`part-toc` (nav.part-toc) sits directly inside `part`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part-toc.allowed-children">
    <rule context="h:nav[contains-token(@class, 'part-toc')]">
      <assert id="vocab.part-toc.allowed-children" role="failure" properties="citation.vocab.part-toc.allowed-children check.vocab.part-toc.allowed-children" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:figcaption] or $c[self::h:ol[contains-token(@class, 'list')]])">`part-toc` (nav.part-toc) holds only `toc-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.part-toc.labelled">
    <rule context="h:nav[contains-token(@class, 'part-toc')]">
      <assert id="vocab.part-toc.labelled" role="failure" properties="citation.vocab.part-toc.labelled check.vocab.part-toc.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`part-toc` (nav.part-toc) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.meaning">
    <rule context="h:section[contains-token(@class, 'chapter')]">
      <assert id="vocab.chapter.meaning" role="failure" properties="citation.vocab.chapter.meaning check.vocab.chapter.meaning" test="contains-token(@epub:type, 'chapter') and contains-token(@role, 'doc-chapter')">`chapter` (section.chapter) carries epub:type `chapter` and role `doc-chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.heading-level">
    <rule context="h:section[contains-token(@class, 'chapter')]">
      <assert id="vocab.chapter.heading-level" role="failure" properties="citation.vocab.chapter.heading-level check.vocab.chapter.heading-level" test="exists((h:h1 | h:header/h:h1)[contains-token(@class, 'title')])">`chapter` (section.chapter) has an h1 heading.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter.labelled">
    <rule context="h:section[contains-token(@class, 'chapter')]">
      <assert id="vocab.chapter.labelled" role="failure" properties="citation.vocab.chapter.labelled check.vocab.chapter.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`chapter` (section.chapter) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.conclusion.meaning">
    <rule context="h:section[contains-token(@class, 'conclusion')]">
      <assert id="vocab.conclusion.meaning" role="failure" properties="citation.vocab.conclusion.meaning check.vocab.conclusion.meaning" test="contains-token(@epub:type, 'conclusion') and contains-token(@role, 'doc-conclusion')">`conclusion` (section.conclusion) carries epub:type `conclusion` and role `doc-conclusion`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.conclusion.labelled">
    <rule context="h:section[contains-token(@class, 'conclusion')]">
      <assert id="vocab.conclusion.labelled" role="failure" properties="citation.vocab.conclusion.labelled check.vocab.conclusion.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`conclusion` (section.conclusion) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epilogue.meaning">
    <rule context="h:section[contains-token(@class, 'epilogue')]">
      <assert id="vocab.epilogue.meaning" role="failure" properties="citation.vocab.epilogue.meaning check.vocab.epilogue.meaning" test="contains-token(@epub:type, 'epilogue') and contains-token(@role, 'doc-epilogue')">`epilogue` (section.epilogue) carries epub:type `epilogue` and role `doc-epilogue`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.epilogue.labelled">
    <rule context="h:section[contains-token(@class, 'epilogue')]">
      <assert id="vocab.epilogue.labelled" role="failure" properties="citation.vocab.epilogue.labelled check.vocab.epilogue.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`epilogue` (section.epilogue) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.afterword.meaning">
    <rule context="h:section[contains-token(@class, 'afterword')]">
      <assert id="vocab.afterword.meaning" role="failure" properties="citation.vocab.afterword.meaning check.vocab.afterword.meaning" test="contains-token(@epub:type, 'afterword') and contains-token(@role, 'doc-afterword')">`afterword` (section.afterword) carries epub:type `afterword` and role `doc-afterword`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.afterword.labelled">
    <rule context="h:section[contains-token(@class, 'afterword')]">
      <assert id="vocab.afterword.labelled" role="failure" properties="citation.vocab.afterword.labelled check.vocab.afterword.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`afterword` (section.afterword) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.section-a.labelled">
    <rule context="h:section[contains-token(@class, 'section')]">
      <assert id="vocab.section-a.labelled" role="failure" properties="citation.vocab.section-a.labelled check.vocab.section-a.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`section-a` (section.section) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-endnotes.meaning">
    <rule context="h:section[contains-token(@class, 'chapter-endnotes')]">
      <assert id="vocab.chapter-endnotes.meaning" role="failure" properties="citation.vocab.chapter-endnotes.meaning check.vocab.chapter-endnotes.meaning" test="contains-token(@epub:type, 'endnotes') and contains-token(@role, 'doc-endnotes')">`chapter-endnotes` (section.chapter-endnotes) carries epub:type `endnotes` and role `doc-endnotes`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-endnotes.parents">
    <rule context="h:section[contains-token(@class, 'chapter-endnotes')]">
      <assert id="vocab.chapter-endnotes.parents" role="failure" properties="citation.vocab.chapter-endnotes.parents check.vocab.chapter-endnotes.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'chapter')]])">`chapter-endnotes` (section.chapter-endnotes) sits directly inside `chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-endnotes.labelled">
    <rule context="h:section[contains-token(@class, 'chapter-endnotes')]">
      <assert id="vocab.chapter-endnotes.labelled" role="failure" properties="citation.vocab.chapter-endnotes.labelled check.vocab.chapter-endnotes.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`chapter-endnotes` (section.chapter-endnotes) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-references.meaning">
    <rule context="h:section[contains-token(@class, 'chapter-references')]">
      <assert id="vocab.chapter-references.meaning" role="failure" properties="citation.vocab.chapter-references.meaning check.vocab.chapter-references.meaning" test="contains-token(@epub:type, 'bibliography') and contains-token(@role, 'doc-bibliography')">`chapter-references` (section.chapter-references) carries epub:type `bibliography` and role `doc-bibliography`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-references.parents">
    <rule context="h:section[contains-token(@class, 'chapter-references')]">
      <assert id="vocab.chapter-references.parents" role="failure" properties="citation.vocab.chapter-references.parents check.vocab.chapter-references.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'chapter')]])">`chapter-references` (section.chapter-references) sits directly inside `chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.chapter-references.labelled">
    <rule context="h:section[contains-token(@class, 'chapter-references')]">
      <assert id="vocab.chapter-references.labelled" role="failure" properties="citation.vocab.chapter-references.labelled check.vocab.chapter-references.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`chapter-references` (section.chapter-references) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.questions.meaning">
    <rule context="h:section[contains-token(@class, 'questions')]">
      <assert id="vocab.questions.meaning" role="failure" properties="citation.vocab.questions.meaning check.vocab.questions.meaning" test="contains-token(@epub:type, 'assessments')">`questions` (section.questions) carries epub:type `assessments`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.questions.parents">
    <rule context="h:section[contains-token(@class, 'questions')]">
      <assert id="vocab.questions.parents" role="failure" properties="citation.vocab.questions.parents check.vocab.questions.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'chapter')]])">`questions` (section.questions) sits directly inside `chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.questions.labelled">
    <rule context="h:section[contains-token(@class, 'questions')]">
      <assert id="vocab.questions.labelled" role="failure" properties="citation.vocab.questions.labelled check.vocab.questions.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`questions` (section.questions) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.review.parents">
    <rule context="h:section[contains-token(@class, 'review')]">
      <assert id="vocab.review.parents" role="failure" properties="citation.vocab.review.parents check.vocab.review.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'chapter')]])">`review` (section.review) sits directly inside `chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.review.labelled">
    <rule context="h:section[contains-token(@class, 'review')]">
      <assert id="vocab.review.labelled" role="failure" properties="citation.vocab.review.labelled check.vocab.review.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`review` (section.review) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.summary.parents">
    <rule context="h:section[contains-token(@class, 'summary')]">
      <assert id="vocab.summary.parents" role="failure" properties="citation.vocab.summary.parents check.vocab.summary.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'chapter')]])">`summary` (section.summary) sits directly inside `chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.summary.labelled">
    <rule context="h:section[contains-token(@class, 'summary')]">
      <assert id="vocab.summary.labelled" role="failure" properties="citation.vocab.summary.labelled check.vocab.summary.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`summary` (section.summary) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.further-reading.parents">
    <rule context="h:section[contains-token(@class, 'further-reading')]">
      <assert id="vocab.further-reading.parents" role="failure" properties="citation.vocab.further-reading.parents check.vocab.further-reading.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'chapter')]])">`further-reading` (section.further-reading) sits directly inside `chapter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.further-reading.labelled">
    <rule context="h:section[contains-token(@class, 'further-reading')]">
      <assert id="vocab.further-reading.labelled" role="failure" properties="citation.vocab.further-reading.labelled check.vocab.further-reading.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`further-reading` (section.further-reading) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.appendix.meaning">
    <rule context="h:section[contains-token(@class, 'appendix')]">
      <assert id="vocab.appendix.meaning" role="failure" properties="citation.vocab.appendix.meaning check.vocab.appendix.meaning" test="contains-token(@epub:type, 'appendix') and contains-token(@role, 'doc-appendix')">`appendix` (section.appendix) carries epub:type `appendix` and role `doc-appendix`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.appendix.labelled">
    <rule context="h:section[contains-token(@class, 'appendix')]">
      <assert id="vocab.appendix.labelled" role="failure" properties="citation.vocab.appendix.labelled check.vocab.appendix.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`appendix` (section.appendix) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnotes.meaning">
    <rule context="h:section[contains-token(@class, 'endnotes')]">
      <assert id="vocab.endnotes.meaning" role="failure" properties="citation.vocab.endnotes.meaning check.vocab.endnotes.meaning" test="contains-token(@epub:type, 'endnotes') and contains-token(@role, 'doc-endnotes')">`endnotes` (section.endnotes) carries epub:type `endnotes` and role `doc-endnotes`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnotes.required-children">
    <rule context="h:section[contains-token(@class, 'endnotes')]">
      <assert id="vocab.endnotes.required-children" role="failure" properties="citation.vocab.endnotes.required-children check.vocab.endnotes.required-children" test="exists(descendant::*[self::h:ol[contains-token(@class, 'list')][ancestor::*[contains-token(@class, 'endnotes')]]])">`endnotes` (section.endnotes) contains `endnote-list`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnotes.labelled">
    <rule context="h:section[contains-token(@class, 'endnotes')]">
      <assert id="vocab.endnotes.labelled" role="failure" properties="citation.vocab.endnotes.labelled check.vocab.endnotes.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`endnotes` (section.endnotes) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.endnote.meaning">
    <rule context="h:li[contains-token(@class, 'endnote')]">
      <assert id="vocab.endnote.meaning" role="failure" properties="citation.vocab.endnote.meaning check.vocab.endnote.meaning" test="contains-token(@epub:type, 'endnote')">`endnote` (li.endnote) carries epub:type `endnote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary.meaning">
    <rule context="h:section[contains-token(@class, 'glossary')]">
      <assert id="vocab.glossary.meaning" role="failure" properties="citation.vocab.glossary.meaning check.vocab.glossary.meaning" test="contains-token(@epub:type, 'glossary') and contains-token(@role, 'doc-glossary')">`glossary` (section.glossary) carries epub:type `glossary` and role `doc-glossary`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary.labelled">
    <rule context="h:section[contains-token(@class, 'glossary')]">
      <assert id="vocab.glossary.labelled" role="failure" properties="citation.vocab.glossary.labelled check.vocab.glossary.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`glossary` (section.glossary) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary-term.meaning">
    <rule context="h:dt[contains-token(@class, 'term')][ancestor::*[contains-token(@class, 'glossary')]]">
      <assert id="vocab.glossary-term.meaning" role="failure" properties="citation.vocab.glossary-term.meaning check.vocab.glossary-term.meaning" test="contains-token(@role, 'term')">`glossary-term` (dt.term) carries role `term`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.glossary-definition.meaning">
    <rule context="h:dd[contains-token(@class, 'definition')][ancestor::*[contains-token(@class, 'glossary')]]">
      <assert id="vocab.glossary-definition.meaning" role="failure" properties="citation.vocab.glossary-definition.meaning check.vocab.glossary-definition.meaning" test="contains-token(@role, 'definition')">`glossary-definition` (dd.definition) carries role `definition`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.meaning">
    <rule context="h:section[contains-token(@class, 'bibliography')]">
      <assert id="vocab.bibliography.meaning" role="failure" properties="citation.vocab.bibliography.meaning check.vocab.bibliography.meaning" test="contains-token(@epub:type, 'bibliography') and contains-token(@role, 'doc-bibliography')">`bibliography` (section.bibliography) carries epub:type `bibliography` and role `doc-bibliography`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography.labelled">
    <rule context="h:section[contains-token(@class, 'bibliography')]">
      <assert id="vocab.bibliography.labelled" role="failure" properties="citation.vocab.bibliography.labelled check.vocab.bibliography.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`bibliography` (section.bibliography) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.bibliography-entry.meaning">
    <rule context="h:p[contains-token(@class, 'entry')][ancestor::*[contains-token(@class, 'bibliography')]]">
      <assert id="vocab.bibliography-entry.meaning" role="failure" properties="citation.vocab.bibliography-entry.meaning check.vocab.bibliography-entry.meaning" test="contains-token(@epub:type, 'biblioentry')">`bibliography-entry` (p.entry) carries epub:type `biblioentry`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.answers.meaning">
    <rule context="h:section[contains-token(@class, 'answers')]">
      <assert id="vocab.answers.meaning" role="failure" properties="citation.vocab.answers.meaning check.vocab.answers.meaning" test="contains-token(@epub:type, 'answers')">`answers` (section.answers) carries epub:type `answers`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.answers.labelled">
    <rule context="h:section[contains-token(@class, 'answers')]">
      <assert id="vocab.answers.labelled" role="failure" properties="citation.vocab.answers.labelled check.vocab.answers.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`answers` (section.answers) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index.meaning">
    <rule context="h:section[contains-token(@class, 'index')]">
      <assert id="vocab.index.meaning" role="failure" properties="citation.vocab.index.meaning check.vocab.index.meaning" test="contains-token(@epub:type, 'index') and contains-token(@role, 'doc-index')">`index` (section.index) carries epub:type `index` and role `doc-index`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index.allowed-children">
    <rule context="h:section[contains-token(@class, 'index')]">
      <assert id="vocab.index.allowed-children" role="failure" properties="citation.vocab.index.allowed-children check.vocab.index.allowed-children" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:figcaption] or $c[self::h:section[contains-token(@class, 'index-group')] or self::h:ul[contains-token(@class, 'list')] or self::h:span[contains-token(@class, 'pagebreak')]])">`index` (section.index) holds only `index-group` or `index-list` or `pagebreak`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index.labelled">
    <rule context="h:section[contains-token(@class, 'index')]">
      <assert id="vocab.index.labelled" role="failure" properties="citation.vocab.index.labelled check.vocab.index.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`index` (section.index) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-group.meaning">
    <rule context="h:section[contains-token(@class, 'index-group')]">
      <assert id="vocab.index-group.meaning" role="failure" properties="citation.vocab.index-group.meaning check.vocab.index-group.meaning" test="contains-token(@epub:type, 'index-group')">`index-group` (section.index-group) carries epub:type `index-group`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-group.parents">
    <rule context="h:section[contains-token(@class, 'index-group')]">
      <assert id="vocab.index-group.parents" role="failure" properties="citation.vocab.index-group.parents check.vocab.index-group.parents" test="exists(parent::*[self::h:section[contains-token(@class, 'index')]])">`index-group` (section.index-group) sits directly inside `index`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-group.labelled">
    <rule context="h:section[contains-token(@class, 'index-group')]">
      <assert id="vocab.index-group.labelled" role="failure" properties="citation.vocab.index-group.labelled check.vocab.index-group.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`index-group` (section.index-group) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-entry-1.meaning">
    <rule context="h:li[contains-token(@class, 'entry-1')][ancestor::*[contains-token(@class, 'index')]]">
      <assert id="vocab.index-entry-1.meaning" role="failure" properties="citation.vocab.index-entry-1.meaning check.vocab.index-entry-1.meaning" test="contains-token(@epub:type, 'index-entry')">`index-entry-1` (li.entry-1) carries epub:type `index-entry`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-entry-2.meaning">
    <rule context="h:li[contains-token(@class, 'entry-2')][ancestor::*[contains-token(@class, 'index')]]">
      <assert id="vocab.index-entry-2.meaning" role="failure" properties="citation.vocab.index-entry-2.meaning check.vocab.index-entry-2.meaning" test="contains-token(@epub:type, 'index-entry')">`index-entry-2` (li.entry-2) carries epub:type `index-entry`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-entry-3.meaning">
    <rule context="h:li[contains-token(@class, 'entry-3')][ancestor::*[contains-token(@class, 'index')]]">
      <assert id="vocab.index-entry-3.meaning" role="failure" properties="citation.vocab.index-entry-3.meaning check.vocab.index-entry-3.meaning" test="contains-token(@epub:type, 'index-entry')">`index-entry-3` (li.entry-3) carries epub:type `index-entry`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.index-entry-4.meaning">
    <rule context="h:li[contains-token(@class, 'entry-4')][ancestor::*[contains-token(@class, 'index')]]">
      <assert id="vocab.index-entry-4.meaning" role="failure" properties="citation.vocab.index-entry-4.meaning check.vocab.index-entry-4.meaning" test="contains-token(@epub:type, 'index-entry')">`index-entry-4` (li.entry-4) carries epub:type `index-entry`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.back-matter.meaning">
    <rule context="h:section[contains-token(@class, 'back-matter')]">
      <assert id="vocab.back-matter.meaning" role="failure" properties="citation.vocab.back-matter.meaning check.vocab.back-matter.meaning" test="contains-token(@epub:type, 'backmatter')">`back-matter` (section.back-matter) carries epub:type `backmatter`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.back-matter.labelled">
    <rule context="h:section[contains-token(@class, 'back-matter')]">
      <assert id="vocab.back-matter.labelled" role="failure" properties="citation.vocab.back-matter.labelled check.vocab.back-matter.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`back-matter` (section.back-matter) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.box.labelled">
    <rule context="h:aside[contains-token(@class, 'box')]">
      <assert id="vocab.box.labelled" role="warning" properties="citation.vocab.box.labelled check.vocab.box.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`box` (aside.box) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.tip.meaning">
    <rule context="h:aside[contains-token(@class, 'tip')]">
      <assert id="vocab.tip.meaning" role="failure" properties="citation.vocab.tip.meaning check.vocab.tip.meaning" test="contains-token(@epub:type, 'tip') and contains-token(@role, 'doc-tip')">`tip` (aside.tip) carries epub:type `tip` and role `doc-tip`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.tip.labelled">
    <rule context="h:aside[contains-token(@class, 'tip')]">
      <assert id="vocab.tip.labelled" role="failure" properties="citation.vocab.tip.labelled check.vocab.tip.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`tip` (aside.tip) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice-box.meaning">
    <rule context="h:aside[contains-token(@class, 'notice')]">
      <assert id="vocab.notice-box.meaning" role="failure" properties="citation.vocab.notice-box.meaning check.vocab.notice-box.meaning" test="contains-token(@epub:type, 'notice') and contains-token(@role, 'note')">`notice-box` (aside.notice) carries epub:type `notice` and role `note`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.notice-box.labelled">
    <rule context="h:aside[contains-token(@class, 'notice')]">
      <assert id="vocab.notice-box.labelled" role="failure" properties="citation.vocab.notice-box.labelled check.vocab.notice-box.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`notice-box` (aside.notice) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.warning.meaning">
    <rule context="h:aside[contains-token(@class, 'warning')]">
      <assert id="vocab.warning.meaning" role="failure" properties="citation.vocab.warning.meaning check.vocab.warning.meaning" test="contains-token(@epub:type, 'warning')">`warning` (aside.warning) carries epub:type `warning`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.warning.labelled">
    <rule context="h:aside[contains-token(@class, 'warning')]">
      <assert id="vocab.warning.labelled" role="failure" properties="citation.vocab.warning.labelled check.vocab.warning.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`warning` (aside.warning) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-objectives.meaning">
    <rule context="h:aside[contains-token(@class, 'learning-objectives')]">
      <assert id="vocab.learning-objectives.meaning" role="failure" properties="citation.vocab.learning-objectives.meaning check.vocab.learning-objectives.meaning" test="contains-token(@epub:type, 'learning-objectives')">`learning-objectives` (aside.learning-objectives) carries epub:type `learning-objectives`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-objectives.labelled">
    <rule context="h:aside[contains-token(@class, 'learning-objectives')]">
      <assert id="vocab.learning-objectives.labelled" role="failure" properties="citation.vocab.learning-objectives.labelled check.vocab.learning-objectives.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`learning-objectives` (aside.learning-objectives) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-outcomes.meaning">
    <rule context="h:aside[contains-token(@class, 'learning-outcomes')]">
      <assert id="vocab.learning-outcomes.meaning" role="failure" properties="citation.vocab.learning-outcomes.meaning check.vocab.learning-outcomes.meaning" test="contains-token(@epub:type, 'learning-outcomes')">`learning-outcomes` (aside.learning-outcomes) carries epub:type `learning-outcomes`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.learning-outcomes.labelled">
    <rule context="h:aside[contains-token(@class, 'learning-outcomes')]">
      <assert id="vocab.learning-outcomes.labelled" role="failure" properties="citation.vocab.learning-outcomes.labelled check.vocab.learning-outcomes.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`learning-outcomes` (aside.learning-outcomes) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.practice.meaning">
    <rule context="h:aside[contains-token(@class, 'practice')]">
      <assert id="vocab.practice.meaning" role="failure" properties="citation.vocab.practice.meaning check.vocab.practice.meaning" test="contains-token(@epub:type, 'practice')">`practice` (aside.practice) carries epub:type `practice`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.practice.labelled">
    <rule context="h:aside[contains-token(@class, 'practice')]">
      <assert id="vocab.practice.labelled" role="failure" properties="citation.vocab.practice.labelled check.vocab.practice.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`practice` (aside.practice) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.case-study.meaning">
    <rule context="h:aside[contains-token(@class, 'case-study')]">
      <assert id="vocab.case-study.meaning" role="failure" properties="citation.vocab.case-study.meaning check.vocab.case-study.meaning" test="contains-token(@epub:type, 'case-study')">`case-study` (aside.case-study) carries epub:type `case-study`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.case-study.labelled">
    <rule context="h:aside[contains-token(@class, 'case-study')]">
      <assert id="vocab.case-study.labelled" role="failure" properties="citation.vocab.case-study.labelled check.vocab.case-study.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`case-study` (aside.case-study) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.footnote.meaning">
    <rule context="h:aside[contains-token(@class, 'footnote')]">
      <assert id="vocab.footnote.meaning" role="failure" properties="citation.vocab.footnote.meaning check.vocab.footnote.meaning" test="contains-token(@epub:type, 'footnote') and contains-token(@role, 'doc-footnote')">`footnote` (aside.footnote) carries epub:type `footnote` and role `doc-footnote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.note.backlink">
    <rule context="h:aside[contains-token(@class, 'footnote')]">
      <assert id="note.backlink" role="failure" properties="citation.note.backlink" test="exists((.//h:a)[1][contains-token(@role, 'doc-backlink')])">A note's first link is a backlink to its reference.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pullquote.meaning">
    <rule context="h:aside[contains-token(@class, 'pullquote')]">
      <assert id="vocab.pullquote.meaning" role="failure" properties="citation.vocab.pullquote.meaning check.vocab.pullquote.meaning" test="contains-token(@epub:type, 'pullquote') and contains-token(@role, 'doc-pullquote')">`pullquote` (aside.pullquote) carries epub:type `pullquote` and role `doc-pullquote`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.pullquote.labelled">
    <rule context="h:aside[contains-token(@class, 'pullquote')]">
      <assert id="vocab.pullquote.labelled" role="failure" properties="citation.vocab.pullquote.labelled check.vocab.pullquote.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`pullquote` (aside.pullquote) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.poetry-credits.meaning">
    <rule context="h:p[contains-token(@class, 'poetry-credits')]">
      <assert id="vocab.poetry-credits.meaning" role="failure" properties="citation.vocab.poetry-credits.meaning check.vocab.poetry-credits.meaning" test="contains-token(@epub:type, 'credits') and contains-token(@role, 'doc-credits')">`poetry-credits` (p.poetry-credits) carries epub:type `credits` and role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.source.meaning">
    <rule context="h:p[contains-token(@class, 'source')]">
      <assert id="vocab.source.meaning" role="failure" properties="citation.vocab.source.meaning check.vocab.source.meaning" test="contains-token(@epub:type, 'credits') and contains-token(@role, 'doc-credits')">`source` (p.source) carries epub:type `credits` and role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.columns.allowed-children">
    <rule context="h:div[contains-token(@class, 'columns')]">
      <assert id="vocab.columns.allowed-children" role="failure" properties="citation.vocab.columns.allowed-children check.vocab.columns.allowed-children" test="every $c in * satisfies ($c[self::h:header or self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:figcaption] or $c[self::h:div[contains-token(@class, 'column')]])">`columns` (div.columns) holds only `column`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.column.parents">
    <rule context="h:div[contains-token(@class, 'column')]">
      <assert id="vocab.column.parents" role="failure" properties="citation.vocab.column.parents check.vocab.column.parents" test="exists(parent::*[self::h:div[contains-token(@class, 'columns')]])">`column` (div.column) sits directly inside `columns`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.figure.list-membership">
    <rule context="h:figure[contains-token(@class, 'figure')]">
      <assert id="vocab.figure.list-membership" role="failure" properties="citation.vocab.figure.list-membership check.vocab.figure.list-membership" test="exists(@id)">`figure` (figure.figure) carries an id, for the list of illustrations to point at.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.fig.figure.structure">
    <rule context="h:figure[contains-token(@class, 'figure')]">
      <assert id="fig.figure.structure" role="failure" properties="citation.fig.figure.structure" test="count(.//h:img) = 1 and exists(h:figcaption) and empty(.//h:table)">A figure holds one image and a caption, and never a table.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.figure-credits.meaning">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::*[contains-token(@class, 'figure')]]">
      <assert id="vocab.figure-credits.meaning" role="failure" properties="citation.vocab.figure-credits.meaning check.vocab.figure-credits.meaning" test="contains-token(@epub:type, 'credits') and contains-token(@role, 'doc-credits')">`figure-credits` (p.credits) carries epub:type `credits` and role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.fig.details.pairing">
    <rule context="h:details">
      <assert id="fig.details.pairing" role="failure" properties="citation.fig.details.pairing" test="contains-token(@class, 'transcript') or (let $id := @id return exists(preceding-sibling::*[1][self::h:figure][@aria-details = $id]) and exists(h:summary))">A long description immediately follows the figure that points at it with aria-details, and has a summary.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table-figure.list-membership">
    <rule context="h:figure[contains-token(@class, 'table')]">
      <assert id="vocab.table-figure.list-membership" role="failure" properties="citation.vocab.table-figure.list-membership check.vocab.table-figure.list-membership" test="exists(@id)">`table-figure` (figure.table) carries an id, for the list of tables to point at.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table-figure.table-kind">
    <rule context="h:figure[contains-token(@class, 'table')]">
      <assert id="vocab.table-figure.table-kind" role="failure" properties="citation.vocab.table-figure.table-kind check.vocab.table-figure.table-kind" test="exists(descendant-or-self::h:table//h:th) and not(descendant-or-self::h:table[@role = 'presentation'])">`table-figure` (figure.table) is a data table, with header cells.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.caption">
    <rule context="h:figure[contains-token(@class, 'table')]">
      <assert id="table.caption" role="warning" properties="citation.table.caption" test="exists(h:figcaption)">A table figure carries a caption.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table-credits.meaning">
    <rule context="h:p[contains-token(@class, 'credits')][ancestor::*[contains-token(@class, 'table')]]">
      <assert id="vocab.table-credits.meaning" role="failure" properties="citation.vocab.table-credits.meaning check.vocab.table-credits.meaning" test="contains-token(@epub:type, 'credits') and contains-token(@role, 'doc-credits')">`table-credits` (p.credits) carries epub:type `credits` and role `doc-credits`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.table.wrapper">
    <rule context="h:div[contains-token(@class, 'table')]">
      <assert id="table.wrapper" role="warning" properties="citation.table.wrapper" test="@tabindex = '0' and exists(h:table)">The table wrapper is focusable (tabindex 0) and holds the table.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table.meaning">
    <rule context="h:table">
      <assert id="vocab.table.meaning" role="failure" properties="citation.vocab.table.meaning check.vocab.table.meaning" test="contains-token(@role, 'table')">`table` (table) carries role `table`.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.table.parents">
    <rule context="h:table">
      <assert id="vocab.table.parents" role="failure" properties="citation.vocab.table.parents check.vocab.table.parents" test="exists(parent::*[self::h:div[contains-token(@class, 'table')]])">`table` (table) sits directly inside `table-wrapper`.</assert>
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
  <pattern id="pattern.struct.lang.spans">
    <rule context="h:span[contains-token(@class, 'lang')]">
      <assert id="struct.lang.spans" role="warning" properties="citation.struct.lang.spans" test="exists(@lang) and @lang = @xml:lang">A language run carries lang and xml:lang, equal.</assert>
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
  <pattern id="pattern.vocab.listing.list-membership">
    <rule context="h:figure[contains-token(@class, 'listing')]">
      <assert id="vocab.listing.list-membership" role="failure" properties="citation.vocab.listing.list-membership check.vocab.listing.list-membership" test="exists(@id)">`listing` (figure.listing) carries an id, for the list of illustrations to point at.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.bpp.listing.structure">
    <rule context="h:figure[contains-token(@class, 'listing')]">
      <assert id="bpp.listing.structure" role="failure" properties="citation.bpp.listing.structure" test="count(h:pre[contains-token(@class, 'code-listing')]) = 1 and exists(h:figcaption) and empty(.//h:img)">A listing holds one code listing and a caption, and no image.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.specification-excerpt.labelled">
    <rule context="h:blockquote[contains-token(@class, 'specification')]">
      <assert id="vocab.specification-excerpt.labelled" role="failure" properties="citation.vocab.specification-excerpt.labelled check.vocab.specification-excerpt.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`specification-excerpt` (blockquote.specification) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.bpp.specification.cited">
    <rule context="h:blockquote[contains-token(@class, 'specification')]">
      <assert id="bpp.specification.cited" role="failure" properties="citation.bpp.specification.cited" test="exists(@cite) and exists(h:p[contains-token(@class, 'source')][last()])">A specification excerpt gives its address in cite and ends with a source paragraph naming it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.conformance.labelled">
    <rule context="h:aside[contains-token(@class, 'conformance')]">
      <assert id="vocab.conformance.labelled" role="failure" properties="citation.vocab.conformance.labelled check.vocab.conformance.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`conformance` (aside.conformance) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.advanced.labelled">
    <rule context="h:aside[contains-token(@class, 'advanced')]">
      <assert id="vocab.advanced.labelled" role="failure" properties="citation.vocab.advanced.labelled check.vocab.advanced.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`advanced` (aside.advanced) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
    </rule>
  </pattern>
  <pattern id="pattern.vocab.specimen.labelled">
    <rule context="h:aside[contains-token(@class, 'specimen')]">
      <assert id="vocab.specimen.labelled" role="failure" properties="citation.vocab.specimen.labelled check.vocab.specimen.labelled" test="exists(@aria-label) or (exists(@aria-labelledby) and (every $l in tokenize(@aria-labelledby) satisfies exists(.//*[@id = $l])))">`specimen` (aside.specimen) carries aria-label, or an aria-labelledby that resolves inside it.</assert>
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
      <assert id="struct.whitespace-paragraph" role="warning" properties="citation.struct.whitespace-paragraph" test="normalize-space(.) != '' or exists(.//h:img | .//m:math)">No paragraph or heading is only whitespace.</assert>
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
      <let name="entries" value="('entry-1', 'entry-2', 'entry-3', 'entry-4')"/>
      <let name="list" value="'list'"/>
      <assert id="index.structure" role="failure" properties="citation.index.structure" test="if (self::h:section) then (every $c in * satisfies exists($c[self::h:h1 or self::h:h2 or self::h:h3 or self::h:h4 or self::h:h5 or self::h:h6 or self::h:ul[contains-token(@class, $list)] or self::h:span[contains-token(@class, 'pagebreak')]])) else (let $d := count(ancestor::h:li) + 1 return exists(parent::h:ul[contains-token(@class, $list)]) and tokenize(@class) = $entries[$d])">Index entries are nested lists, each entry carrying the profile's class for its level; a letter group holds its heading and its list only.</assert>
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
    <property id="citation.vocab.subtitle.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.subtitle.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.authors.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.authors.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.label.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.label.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.ordinal.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.ordinal.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.number.required-children" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.number.required-children" role="check">struct.grammar</property>
    <property id="citation.vocab.title-proper.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.title-proper.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pagebreak.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.pagebreak.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pagebreak.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.pagebreak.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.cover.required-children" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.cover.required-children" role="check">struct.grammar</property>
    <property id="citation.vocab.cover.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.cover.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.cover-image.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.cover-image.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.half-title.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.half-title.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.half-title.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.half-title.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.series-page.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.series-page.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.series-page.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.series-page.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.title-page.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.title-page.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.title-page.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.title-page.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.copyright.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.copyright.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.copyright.allowed-children" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.copyright.allowed-children" role="check">struct.grammar</property>
    <property id="citation.vocab.copyright.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.copyright.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.notice.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.notice.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.notice.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.notice.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.notice.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.notice.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.cip.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.cip.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.cip.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.cip.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.colophon.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.colophon.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.colophon.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.colophon.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.colophon.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.colophon.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.dedication.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.dedication.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.dedication.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.dedication.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.epigraph.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.epigraph.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.epigraph.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.epigraph.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.epigraph-credits.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.epigraph-credits.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.endorsements.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.endorsements.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.endorsements.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.endorsements.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.endorsement-credits.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.endorsement-credits.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.foreword.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.foreword.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.foreword.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.foreword.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.preface.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.preface.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.preface.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.preface.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.acknowledgements.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.acknowledgements.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.acknowledgements.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.acknowledgements.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.introduction.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.introduction.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.introduction.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.introduction.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.prologue.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.prologue.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.prologue.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.prologue.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.contributors.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.contributors.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.contributors.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.contributors.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.about-the-author.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.about-the-author.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.about-the-author.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.about-the-author.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.abbreviations.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.abbreviations.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.abbreviations.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.abbreviations.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.chronology.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.chronology.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chronology.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.chronology.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.front-matter.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.front-matter.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.front-matter.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.front-matter.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.toc.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.toc.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.toc.required-children" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.toc.required-children" role="check">struct.grammar</property>
    <property id="citation.vocab.toc.allowed-children" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.toc.allowed-children" role="check">struct.grammar</property>
    <property id="citation.vocab.toc.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.toc.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.toc-list.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.toc-list.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.loi.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.loi.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.loi.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.loi.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.lot.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.lot.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.lot.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.lot.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.loa.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.loa.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.loa.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.loa.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.lov.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.lov.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.lov.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.lov.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.part.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.part.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.part.heading-level" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.part.heading-level" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.part.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.part.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.part-toc.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.part-toc.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.part-toc.allowed-children" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.part-toc.allowed-children" role="check">struct.grammar</property>
    <property id="citation.vocab.part-toc.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.part-toc.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.chapter.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.chapter.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter.heading-level" role="citation">WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings</property>
    <property id="check.vocab.chapter.heading-level" role="check">struct.heading.sequence</property>
    <property id="citation.vocab.chapter.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.chapter.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.conclusion.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.conclusion.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.conclusion.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.conclusion.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.epilogue.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.epilogue.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.epilogue.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.epilogue.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.afterword.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.afterword.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.afterword.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.afterword.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.section-a.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.section-a.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.chapter-endnotes.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.chapter-endnotes.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter-endnotes.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.chapter-endnotes.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.chapter-endnotes.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.chapter-endnotes.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.chapter-references.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.chapter-references.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.chapter-references.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.chapter-references.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.chapter-references.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.chapter-references.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.questions.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.questions.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.questions.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.questions.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.questions.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.questions.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.review.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.review.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.review.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.review.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.summary.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.summary.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.summary.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.summary.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.further-reading.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.further-reading.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.further-reading.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.further-reading.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.appendix.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.appendix.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.appendix.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.appendix.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.endnotes.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.endnotes.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.endnotes.required-children" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.endnotes.required-children" role="check">struct.grammar</property>
    <property id="citation.vocab.endnotes.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.endnotes.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.endnote.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.endnote.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.glossary.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.glossary.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.glossary.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.glossary.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.glossary-term.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.glossary-term.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.glossary-definition.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.glossary-definition.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.bibliography.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.bibliography.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.bibliography.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.bibliography.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.bibliography-entry.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.bibliography-entry.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.answers.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.answers.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.answers.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.answers.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.index.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.index.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.index.allowed-children" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.index.allowed-children" role="check">struct.grammar</property>
    <property id="citation.vocab.index.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.index.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.index-group.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.index-group.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.index-group.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.index-group.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.index-group.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.index-group.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.index-entry-1.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.index-entry-1.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.index-entry-2.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.index-entry-2.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.index-entry-3.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.index-entry-3.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.index-entry-4.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.index-entry-4.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.back-matter.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.back-matter.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.back-matter.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.back-matter.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.box.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.box.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.tip.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.tip.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.tip.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.tip.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.notice-box.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.notice-box.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.notice-box.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.notice-box.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.warning.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.warning.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.warning.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.warning.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.learning-objectives.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.learning-objectives.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.learning-objectives.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.learning-objectives.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.learning-outcomes.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.learning-outcomes.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.learning-outcomes.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.learning-outcomes.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.practice.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.practice.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.practice.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.practice.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.case-study.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.case-study.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.case-study.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.case-study.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.footnote.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.footnote.meaning" role="check">struct.semantics.required</property>
    <property id="citation.note.backlink" role="citation">DPUB-ARIA 1.1 doc-backlink; DAISY Knowledge Base html/notes</property>
    <property id="citation.vocab.pullquote.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.pullquote.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.pullquote.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.pullquote.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.poetry-credits.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.poetry-credits.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.source.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.source.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.columns.allowed-children" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.columns.allowed-children" role="check">struct.grammar</property>
    <property id="citation.vocab.column.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.column.parents" role="check">struct.grammar</property>
    <property id="citation.vocab.figure.list-membership" role="citation">EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc</property>
    <property id="check.vocab.figure.list-membership" role="check">nav.loi-lot.required</property>
    <property id="citation.fig.figure.structure" role="citation">DAISY Knowledge Base html/figures; HTML figure element</property>
    <property id="citation.vocab.figure-credits.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.figure-credits.meaning" role="check">struct.semantics.required</property>
    <property id="citation.fig.details.pairing" role="citation">WAI-ARIA 1.2 aria-details; DAISY Knowledge Base html/images</property>
    <property id="citation.vocab.table-figure.list-membership" role="citation">EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc</property>
    <property id="check.vocab.table-figure.list-membership" role="check">nav.loi-lot.required</property>
    <property id="citation.vocab.table-figure.table-kind" role="citation">WCAG 2.2 1.3.1; DAISY Knowledge Base html/tables</property>
    <property id="check.vocab.table-figure.table-kind" role="check">table.data-vs-layout</property>
    <property id="citation.table.caption" role="citation">EPUB Structural Semantics Vocabulary lot; DAISY Knowledge Base navigation/toc</property>
    <property id="citation.vocab.table-credits.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.table-credits.meaning" role="check">struct.semantics.required</property>
    <property id="citation.table.wrapper" role="citation">DAISY Knowledge Base html/tables; WCAG 2.2 2.1.1</property>
    <property id="citation.vocab.table.meaning" role="citation">EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4</property>
    <property id="check.vocab.table.meaning" role="check">struct.semantics.required</property>
    <property id="citation.vocab.table.parents" role="citation">Book Production Schema base profile (structure)</property>
    <property id="check.vocab.table.parents" role="check">struct.grammar</property>
    <property id="citation.av.audio.transcript" role="citation">WCAG 2.2 SC 1.2.1 (audio-only, prerecorded); EPUB 3.3 §3.2 (core media types)</property>
    <property id="citation.av.video.captions" role="citation">WCAG 2.2 SC 1.2.2 (captions, prerecorded), SC 1.2.3 (audio description or media alternative)</property>
    <property id="citation.av.transcript.pairing" role="citation">WCAG 2.2 SC 1.2.1, SC 1.2.3 (media alternative); WAI-ARIA 1.2 aria-details</property>
    <property id="citation.note.ref.role" role="citation">DPUB-ARIA 1.1 doc-noteref; DAISY Knowledge Base html/notes</property>
    <property id="citation.struct.lang.spans" role="citation">WCAG 2.2 3.1.2; DAISY Knowledge Base html/lang</property>
    <property id="citation.struct.dir" role="citation">WCAG 2.2 1.3.2; DAISY Knowledge Base html/dir</property>
    <property id="citation.bpp.listing.language" role="citation">Book Production Press style guide (README.md, Code)</property>
    <property id="citation.vocab.listing.list-membership" role="citation">EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc</property>
    <property id="check.vocab.listing.list-membership" role="check">nav.loi-lot.required</property>
    <property id="citation.bpp.listing.structure" role="citation">Book Production Press style guide (README.md, Code); HTML figure element</property>
    <property id="citation.vocab.specification-excerpt.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.specification-excerpt.labelled" role="check">struct.section.labelled</property>
    <property id="citation.bpp.specification.cited" role="citation">Book Production Press style guide (README.md, Quotation)</property>
    <property id="citation.vocab.conformance.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.conformance.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.advanced.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.advanced.labelled" role="check">struct.section.labelled</property>
    <property id="citation.vocab.specimen.labelled" role="citation">WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections</property>
    <property id="check.vocab.specimen.labelled" role="check">struct.section.labelled</property>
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
