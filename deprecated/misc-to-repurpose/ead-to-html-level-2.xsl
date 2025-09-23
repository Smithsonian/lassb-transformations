<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
    xmlns:ns2="http://www.w3.org/1999/xlink" xmlns:ead="urn:isbn:1-931666-22-9"
    exclude-result-prefixes="xs xsl xd ead ns2" version="2.0">

    <xsl:output method="xml" indent="yes" encoding="UTF-8" omit-xml-declaration="yes"/>
    <xsl:strip-space elements="*"/>


    <xsl:template match="/">

        <xsl:apply-templates select="/ead:ead/ead:archdesc/ead:dsc/ead:*" mode="treeData"/>


    </xsl:template>

    <xsl:template name="display_nodespath">
        <xsl:for-each select="ancestor-or-self::ead:c">
            <xsl:if test="ead:did/ead:unitid">
                <xsl:apply-templates select="ead:did/ead:unitid"/>
                <xsl:text>: </xsl:text>
            </xsl:if>
            
            <!-- if untitled, supply '[untitled]' for display purposes -->
            <xsl:choose>
                <xsl:when test="ead:did/ead:unittitle[not(node())]">
                    <xsl:text>[untitled]</xsl:text>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:apply-templates select="ead:did/ead:unittitle[node()]"/>
                </xsl:otherwise>
            </xsl:choose>
            
            <xsl:if test="not(position()=last())">
                <xsl:text> / </xsl:text>
            </xsl:if>
        </xsl:for-each>
    </xsl:template>



    <xsl:template mode="treeData"
        match="ead:c | ead:c01 | ead:c02 | ead:c03 | ead:c04 |ead:c05 | ead:c06 | ead:c07 | ead:c08 | ead:c09 | ead:c10 | ead:c11 | ead:c12">

        <xsl:choose>
            <xsl:when
                test="ead:c | ead:c02 | ead:c03 | ead:c04 |ead:c05 | ead:c06 | ead:c07 | ead:c08 | ead:c09 | ead:c10 | ead:c11 | ead:c12">
                <xsl:variable name="apos">'</xsl:variable>

                <xsl:element name="item">
                    <xsl:attribute name="type">
                        <!-- isn't this just printing out 'container' no mater what the value of @level is? -->
                        <xsl:choose>
                            <xsl:when test="@level='series'">
                                <xsl:value-of>container</xsl:value-of>
                            </xsl:when>
                            <xsl:otherwise>container</xsl:otherwise>
                        </xsl:choose>
                        </xsl:attribute>
                    <xsl:attribute name="id">
                        <xsl:value-of select="@id"/>
                    </xsl:attribute>
                    <xsl:if test="ead:dao | ead:did/ead:dao | ead:did/ead:daogrp">            
                        <xsl:attribute name="daoLink">
                            <xsl:value-of select="ead:dao/@ns2:href | ead:did/ead:dao/@ns2:href | ead:did/ead:daogrp/ead:daoloc[@ns2:role eq 'web-resource-link']/@ns2:href"/>
                        </xsl:attribute>
                    </xsl:if>  
                    <itemtitle>
                      <xsl:value-of
                          select="ead:did/ead:unittitle/normalize-space()"/>
                      <xsl:if test="ead:did/ead:unittitle and ead:did/ead:unitdate">
                        <xsl:text>, </xsl:text>
                      </xsl:if>
                      <xsl:value-of
                              select="ead:did/ead:unitdate"  separator=", "/>
                    </itemtitle>

  <nodetextfull>
                        <xsl:call-template name="display_nodespath"/>
                    </nodetextfull>
                    <level>
                        <xsl:call-template name="series_title">
                            <xsl:with-param name="from-treeData-mode" select="true()"
                                as="xs:boolean"/>
                        </xsl:call-template>
                    </level>

                        <xsl:apply-templates mode="treeData"/>
                </xsl:element>
            </xsl:when>
            <xsl:otherwise>
                <xsl:element name="item">
                    <xsl:variable name="apos">'</xsl:variable>
                    <xsl:attribute name="id">
                        <xsl:value-of select="@id"/>
                    </xsl:attribute>
                    <xsl:if test="ead:dao | ead:did/ead:dao | ead:did/ead:daogrp">            
                        <xsl:attribute name="daoLink">
                            <xsl:value-of select="ead:dao/@ns2:href | ead:did/ead:dao/@ns2:href | ead:did/ead:daogrp/ead:daoloc[@ns2:role eq 'web-resource-link']/@ns2:href"/>
                        </xsl:attribute>
                    </xsl:if>  
                    <xsl:attribute name="type">file</xsl:attribute>
                    <itemtitle>
                      <xsl:value-of
                          select="ead:did/ead:unittitle/normalize-space()"/>
                      <xsl:if test="ead:did/ead:unittitle and ead:did/ead:unitdate">
                          <xsl:text>, </xsl:text>
                      </xsl:if>
                      <xsl:value-of
                        select="ead:did/ead:unitdate"  separator=", "/>
                    </itemtitle>
  <nodetextfull>
                        <xsl:call-template name="display_nodespath"/>
                    </nodetextfull>
                    <level>
                        <xsl:call-template name="series_title1">
                            <xsl:with-param name="from-treeData-mode" select="true()"
                                as="xs:boolean"/>
                        </xsl:call-template>
                    </level>
                </xsl:element>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>

    <xsl:template mode="treeData" match="*">

        <xsl:for-each select=".">
            <nodetext>
                <xsl:apply-templates mode="#current"/>
            </nodetext>
        </xsl:for-each>

    </xsl:template>

    <xsl:template name="series_title1">
        <xsl:param name="xpath" select="ead:did"/>
        <xsl:param name="from-treeData-mode" select="false()" as="xs:boolean"/>
            <xsl:if test="$xpath/ead:container[@type ='Box']">
                <xsl:text>Box </xsl:text><xsl:value-of select="$xpath/ead:container[@type ='Box']"/>
            </xsl:if>
        <xsl:if test="$xpath/ead:container[@type ='Folder']">
            <xsl:text>, Folder </xsl:text><xsl:value-of select="$xpath/ead:container[@type ='Folder']"/>
        </xsl:if>
   </xsl:template>

    <xsl:template name="series_title">
        <xsl:param name="xpath" select="ead:did"/>
        <xsl:param name="from-treeData-mode" select="false()" as="xs:boolean"/>
        <xsl:value-of select="$xpath/ead:unitid"/>

    </xsl:template>

</xsl:stylesheet>