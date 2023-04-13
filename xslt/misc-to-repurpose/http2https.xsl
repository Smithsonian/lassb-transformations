<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns="urn:isbn:1-931666-22-9" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fn="http://www.w3.org/2005/xpath-functions" 
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl" 
    xmlns:ead="urn:isbn:1-931666-22-9"
    xmlns:xlink="http://www.w3.org/1999/xlink" 
    xmlns:ns2="http://www.w3.org/1999/xlink"
    version="2.0" exclude-result-prefixes="#all">
   
   <!-- Change all sirismm from http to https 
        Adjust template match if intending to change edan slideshows etc as well -->

    
    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>
    
    <xsl:template match="ead:dao[matches(@*:href,'http://sirismm')]
        | ead:extref[matches(@*:href,'http://sirismm')]">
        
            <xsl:copy>
                <xsl:apply-templates select="@*"/>
                <xsl:attribute name="ns2:href" 
                    select="replace(@*:href,'http://sirismm','https://sirismm')"/>
                <xsl:apply-templates select="node()"/>
            </xsl:copy>
           
    </xsl:template>
    
    <!-- also checking text() due to 
      <p>
        <extref href="http://sirismm.si.edu/hsfa/pdfs/2005_11_5_shotlogs.pdf">
            http://sirismm.si.edu/hsfa/pdfs/2005_11_5_shotlogs.pdf
        </extref> 
      </p>
    -->
    <xsl:template match="*/text()">
        <xsl:value-of select="replace(.,'http://sirismm', 'https://sirismm')" />
    </xsl:template>
    
</xsl:stylesheet>
