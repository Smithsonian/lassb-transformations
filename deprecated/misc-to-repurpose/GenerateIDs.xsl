<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xlink="http://www.w3.org/1999/xlink"
    xmlns:ead="urn:isbn:1-931666-22-9"
    version="2.0">
    
    <!--standard identity template, which does all of the copying-->
    <xsl:template match="@*|node()">
        <xsl:copy>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>
    
    <!--NCK: adds an @id attribute to the first container element that doesn't already have an @id or @parent attribute. Reproduces AT and ASpace's container groupings; facilitates PDF generation-->
    <xsl:template match="ead:container[not(@id|@parent)][1]">
        <xsl:copy>
            <xsl:attribute name="id">
                <xsl:value-of select="concat('cid',generate-id())"/>
            </xsl:attribute>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>
    
    <!--adds a @parent attribute to the following container elements that don't already have an @id or @parent attribute. Reproduces AT and ASpace's container groupings; facilitates PDF generation-->
    <xsl:template match="ead:container[not(@id|@parent)][position() > 1]">
        <xsl:copy>
            <xsl:attribute name="parent">
                <xsl:value-of select="concat('cid',generate-id(../ead:container[not(@id|@parent)][1]))"/>
            </xsl:attribute>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>
    
    <!--NCK: adds an @id attribute to elements that don't already have an @id attribute. Reproduces AT and ASpace's @id usage; facilitates PDF generation. Starts with refID, not ref, to avoid duplicatation with sia.xsl. If needed for SOVA navigation, add additional EAd elements below.-->
    <xsl:template match="ead:abstract[not(@id)]
       | ead:did/ead:langmaterial[not(@id)]
       | ead:did/ead:materialspec[not(@id)]
       | ead:did/ead:physdesc[not(@id)]
       | ead:did/ead:physloc[not(@id)]
       | ead:accessrestrict[not(@id)]
       | ead:accruals[not(@id)]
       | ead:acqinfo[not(@id)]
       | ead:altformavail[not(@id)]
       | ead:appraisal[not(@id)]
       | ead:arrangement[not(@id)]
       | ead:bibliography[not(@id)]
       | ead:bioghist[not(@id)]
       | ead:c[not(@id)]
       | ead:c01[not(@id)]
       | ead:c02[not(@id)]
       | ead:c03[not(@id)]       
       | ead:c04[not(@id)]
       | ead:c05[not(@id)]
       | ead:c06[not(@id)]
       | ead:c07[not(@id)]
       | ead:c08[not(@id)]
       | ead:c09[not(@id)]
       | ead:c10[not(@id)]
       | ead:c11[not(@id)]
       | ead:c12[not(@id)]
       | ead:controlaccess[not(@id)]
       | ead:custodhist[not(@id)]
       | ead:dao[not(@id)]
       | ead:daogrp[not(@id)]
       | ead:descgrp[not(@id)]
       | ead:did[not(@id)]
       | ead:dsc[not(@id)]
       | ead:fileplan[not(@id)]
       | ead:index[not(@id)]
       | ead:odd[not(@id)]
       | ead:originalsloc[not(@id)]
       | ead:otherfindaid[not(@id)]
       | ead:phystech[not(@id)]
       | ead:prefercite[not(@id)]
       | ead:processinfo[not(@id)]
       | ead:relatedmaterial[not(@id)]
       | ead:scopecontent[not(@id)]
       | ead:separatedmaterial[not(@id)]
       | ead:userestrict[not(@id)]">
        <xsl:copy>
            <xsl:attribute name="id">
                <xsl:value-of select="concat('refID',generate-id())"/>
            </xsl:attribute>
            <xsl:apply-templates select="@*|node()"/>
        </xsl:copy>
    </xsl:template>
    
</xsl:stylesheet>
