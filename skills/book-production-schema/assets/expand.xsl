<?xml version="1.0" encoding="UTF-8"?>
<!-- Run with Saxon's -xi:on and the initial template main: each document named in $docs (one
     path a line) is copied to $out with its XIncludes expanded, and the output is the map, one
     "document TAB copy" a line. The attributes XInclude adds to an included element (its base
     URI, and an empty language where the including document states none) are dropped, since a
     package never carries them. -->
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs">
  <xsl:param name="docs" as="xs:string"/>
  <xsl:param name="out" as="xs:string"/>
  <xsl:output method="text"/>
  <xsl:mode on-no-match="shallow-copy"/>
  <xsl:template match="@xml:base | @xml:lang[. = '']"/>
  <xsl:template name="main">
    <xsl:for-each select="tokenize($docs, '\n')[normalize-space()]">
      <xsl:variable name="copy" select="concat($out, '/', format-number(position(), '0000'), '.xhtml')"/>
      <xsl:result-document href="{'file://' || $copy}" method="xml" encoding="UTF-8">
        <xsl:apply-templates select="doc('file://' || .)"/>
      </xsl:result-document>
      <xsl:value-of select="concat(., '&#9;', $copy, '&#10;')"/>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
