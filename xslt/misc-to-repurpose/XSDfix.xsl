<xsl:stylesheet xmlns="urn:isbn:1-931666-22-9" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:ns2="http://www.w3.org/1999/xlink" 
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    version="2.0">
    
    <xsl:output method="xml" version="1.0" omit-xml-declaration="no" indent="yes" encoding="UTF-8"/>
    
    <!-- Files FA09-206.xml, FA85-097.xml, FA85-106.xml and FA95-166.xml will fail 
    due to invalid element 'boxcount'-->
    
    <!--  The XSD restricts the value of the countrycode to ISO 3166-1 alpha-2 codes. This next variable assumes the
                  countrycode attribute of the eadid element is the correct one, ensures it's upper case (as lower or mixed
                  case will cause a validation failure) and then makes it available to be used everywhere else the countrycode
                  is required. This also assumes that all countrycode values are the same in a given a record. If not, then this
                  needs to be revisited. For now, though, some country codes are set to values that do not validate (for example,
                  the unitid element has the attribute countrycode="iso3166-1"), so this ensures they do. -->
    <xsl:variable name="normalized-country-code">
        <xsl:value-of select="upper-case(normalize-space(/ead/eadheader/eadid/@countrycode))"/>
    </xsl:variable>

    <xsl:template match="ead" priority="1">
        <!--  calling the xlink schema namespace "ns2" matches what AT produces on an export -->
        <ead xmlns:ns2="http://www.w3.org/1999/xlink" xmlns="urn:isbn:1-931666-22-9"
            xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
            <xsl:attribute name="xsi:schemaLocation">urn:isbn:1-931666-22-9 http://www.loc.gov/ead/ead.xsd</xsl:attribute>
            <xsl:apply-templates select="@* | node()"/>
        </ead>
    </xsl:template>
    
    <!-- template for elements without a namespace -->
    <xsl:template match="*[namespace-uri() = '']">
        <xsl:element name="{local-name()}" namespace="urn:isbn:1-931666-22-9">
            <xsl:apply-templates select="@* | node()"/>
        </xsl:element>
    </xsl:template>
    
    <!--  Identity transformation -->
    <xsl:template match="@* | node()">
        <xsl:copy>
            <xsl:apply-templates select="@* | node()"/>
        </xsl:copy>
    </xsl:template>
    
    <!-- uppercase country code-->
    <xsl:template match="eadid/@countrycode">
        <xsl:variable name="lowercase-code" select="'abcdefghijklmnopqrstuvwxyz'" />
       
        <xsl:if test=". = $lowercase-code">
        <xsl:attribute name="countrycode">
            <xsl:value-of select="$normalized-country-code"/>
        </xsl:attribute>
        </xsl:if>
    </xsl:template>
    
    <!-- Attributes in <dao> are defined in a different namespace; and some of their valid values
                 are bound to a set that's different from what's permitted by the DTD. The namespace prefix
                 ns2: matches what AT produces. -->
    <xsl:template match="dao/@*">
        <xsl:choose>
            <xsl:when test="local-name() eq 'linktype'">
                <xsl:attribute name="ns2:type" namespace="http://www.w3.org/1999/xlink"><xsl:value-of select="."/></xsl:attribute>
            </xsl:when>
            <xsl:when test="local-name() eq 'href'">
                <xsl:attribute name="ns2:href" namespace="http://www.w3.org/1999/xlink"><xsl:value-of select="."/></xsl:attribute>
            </xsl:when>
            <xsl:when test="local-name()='actuate'">
                <xsl:attribute name="ns2:actuate" namespace="http://www.w3.org/1999/xlink">
                    <xsl:choose>
                        <xsl:when test=".='onload'">onLoad</xsl:when>
                        <xsl:when test=".='onrequest'">onRequest</xsl:when>
                        <xsl:when test=".='actuateother'">other</xsl:when>
                        <xsl:when test=".='actuatenone'">none</xsl:when>
                        <xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
                    </xsl:choose>
                </xsl:attribute>
            </xsl:when>
            <xsl:when test="name()='show'">
                <xsl:attribute name="ns2:show" namespace="http://www.w3.org/1999/xlink">
                    <xsl:choose>
                        <xsl:when test=".='showother'">other</xsl:when>
                        <xsl:when test=".='shownone'">none</xsl:when>
                        <xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
                    </xsl:choose>
                </xsl:attribute>
            </xsl:when>
            <xsl:otherwise>
                
                    <xsl:copy/>
                
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
