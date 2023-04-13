<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns="urn:isbn:1-931666-22-9" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fn="http://www.w3.org/2005/xpath-functions" xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl" xmlns:ead="urn:isbn:1-931666-22-9"
    xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:ns2="http://www.w3.org/1999/xlink"
    version="2.0">
   
   <!-- this template changes relative to fully qualified urls for SIA ead-->

    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="ead:ead[ead:eadheader/ead:eadid/@mainagencycode = 'DSI-AI']//ead:dao/@ns2:href[starts-with(.,'/sites')]">
                <xsl:attribute name="ns2:href">
                    <xsl:value-of select="concat('http://siarchives.si.edu',.)"/>
                </xsl:attribute>
        
    </xsl:template>
    
</xsl:stylesheet>
