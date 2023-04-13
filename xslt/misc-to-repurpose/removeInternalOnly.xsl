<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl" xmlns:ns2="http://www.w3.org/1999/xlink" xmlns:ead="urn:isbn:1-931666-22-9" xmlns:sova="http://www.myNameSpace.com/myfunctions" exclude-result-prefixes="xs xsl xd ead ns2" version="2.0">

    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>
	
	<!-- if audience = internal on any element, suppress it -->
	<xsl:template match="ead:*[@audience='internal']" priority="1"/>

	
</xsl:stylesheet>
