<?xml version="1.0" encoding="UTF-8"?>
<!-- One line per Schematron finding: "rule (severity) at location: text", the location without
     its namespaces. Nothing when there is none. -->
<xsl:stylesheet version="3.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:svrl="http://purl.oclc.org/dsdl/svrl">
  <xsl:output method="text"/>
  <xsl:template match="/">
    <xsl:for-each select="//svrl:failed-assert | //svrl:successful-report">
      <xsl:value-of select="concat(@id, ' (', (@role, 'failure')[1], ') at ',
          replace(@location, 'Q\{[^}]*\}', ''), ': ', normalize-space(svrl:text), '&#10;')"/>
    </xsl:for-each>
  </xsl:template>
</xsl:stylesheet>
