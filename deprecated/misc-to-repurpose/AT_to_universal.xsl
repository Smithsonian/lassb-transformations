<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet 
        xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
        xmlns:xs="http://www.w3.org/2001/XMLSchema" 
        xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
        xmlns:ns2="http://www.w3.org/1999/xlink" 
        xmlns:ead="urn:isbn:1-931666-22-9"
        xmlns:sova="http://www.myNameSpace.com/myfunctions"
        exclude-result-prefixes="xs xsl xd ead ns2" version="2.0">

        <xsl:function name="sova:getFilename">
                <xsl:param name="str"/>
                <!--str e.g. document-uri(.), filename and path-->
                <xsl:param name="char"/>
                <xsl:value-of select="subsequence(reverse(tokenize($str, $char)), 1, 1)"
                        disable-output-escaping="yes"/>
        </xsl:function>

        <xd:doc scope="stylesheet">
                <xd:desc>
                        <xd:p>
                                <xd:b>Created on:</xd:b> June 17th, 2015 </xd:p>
                        <xd:p>
                                <xd:b>Author:</xd:b> bowmang </xd:p>
                        <xd:p>The solr transformation xml</xd:p>
                </xd:desc>
        </xd:doc>
        <!--<xsl:output name="solrindex" method="xml" 
                version="1.0" encoding="UTF-8"
                omit-xml-declaration="no" 
                standalone="yes" indent="yes" 
                media-type="text/xml"/>-->
        
        <xsl:strip-space elements="*"/>
        
        <xsl:output method="xml" 
                version="1.0" encoding="UTF-8"
                omit-xml-declaration="no" 
                standalone="yes" indent="yes" 
                media-type="text/xml"/>
        
        <xsl:template match="/">
                <xml>
                        <add>
                                <doc>
                                        <xsl:call-template name="header-archdesc-section"/>
                                        <xsl:call-template name="titlesAndnotes"/>
                                </doc>
                        </add>
                </xml>
        </xsl:template>

        <xsl:template name="header-archdesc-section">
                <!--<xsl:for-each select="//ead:notestmt/ead:note//ead:num">
                        <edan_ID>
                                <xsl:value-of select="./@type"/>
                                <xsl:text>_</xsl:text>
                                <xsl:value-of select="."/>
                        </edan_ID>
                </xsl:for-each>-->
                <id>
                        <xsl:value-of
                                select="concat('sova.', lower-case(normalize-space(/ead:ead/ead:archdesc/ead:did/ead:unitid[1])))"
                        />
                </id>
                <xsl:choose>

                        <xsl:when
                                test="/ead:ead/ead:eadheader/ead:filedesc/ead:titlestmt/ead:titleproper[not(@type='filing')]">
                                <coll_fulltitle>
                                        <xsl:apply-templates
                                                select="/ead:ead/ead:eadheader/ead:filedesc/ead:titlestmt/ead:titleproper[not(@type='filing')]"
                                                mode="fa-page-title"/>
                                        <xsl:if
                                                test="/ead:ead/ead:eadheader/ead:filedesc/ead:titlestmt/ead:subtitle">
                                                <xsl:text>, </xsl:text>
                                                <xsl:value-of
                                                  select="upper-case(/ead:ead/ead:eadheader/ead:filedesc/ead:titlestmt/ead:subtitle)"
                                                />
                                        </xsl:if>
                                        <!--add something here to remove trailing punctuation? (ex: ., ;, etc.) -->
                                </coll_fulltitle>

                        </xsl:when>
                        <xsl:otherwise/>
                </xsl:choose>
                <!-- straight xsl transf -->
                <xsl:if test="/ead:ead/ead:archdesc/ead:did/ead:unittitle">
                        <coll_unittitle>
                                <xsl:value-of select="/ead:ead/ead:archdesc/ead:did/ead:unittitle"/>
                        </coll_unittitle>
                </xsl:if>
                <xsl:if test="/ead:ead/ead:archdesc/ead:did/ead:unitid">
                        <xsl:variable name="uc" select="/ead:ead/ead:archdesc/ead:did/ead:unitid[1]"/>
                        <record_ID>
                                <xsl:value-of select="$uc"/>
                        </record_ID>
                        <coll_unitid>
                                <xsl:value-of select="$uc"/>
                        </coll_unitid>
                        <filelocation>
                                <xsl:variable name="filename-of-ead-record"
                                        select="sova:getFilename(base-uri(), '/')"/>
                                <xsl:value-of
                                        select="concat('https://sirismm.si.edu/EADs/', $filename-of-ead-record)"
                                        disable-output-escaping="yes"/>
                        </filelocation>

                        <xsl:variable name="unit_code" select="substring-before($uc, '.')"/>
                        <unit_code>
                                <xsl:choose>
                                        <xsl:when test="($unit_code)">
                                                <xsl:value-of select="$unit_code"/>
                                        </xsl:when>
                                        <xsl:otherwise>
                                                <xsl:variable name="filename-of-ead-record"
                                                  select="sova:getFilename(base-uri(), '/')"/>
                                                <xsl:value-of
                                                  select="substring-before($filename-of-ead-record,'.')"
                                                />
                                        </xsl:otherwise>
                                </xsl:choose>
                        </unit_code>
                </xsl:if>

                <xsl:if test="/ead:ead/ead:archdesc/ead:did/ead:repository/ead:corpname">
                        <coll_corpname>
                                <xsl:value-of
                                        select="/ead:ead/ead:archdesc/ead:did/ead:repository/ead:corpname"
                                />
                        </coll_corpname>
                </xsl:if>

                <xsl:if test="/ead:ead/ead:archdesc/ead:did/ead:physdesc">
                        <coll_size>
                                <xsl:value-of
                                        select="/ead:ead/ead:archdesc/ead:did/ead:physdesc/ead:extent"
                                        separator=", "/>
                        </coll_size>
                </xsl:if>
                <coll_abstract>
                        <xsl:choose>
                                <xsl:when test="/ead:ead/ead:archdesc/ead:did/ead:abstract">
                                        <xsl:variable name="abstract">
                                                <xsl:value-of select="/ead:ead/ead:archdesc/ead:did/ead:abstract"/>
                                        </xsl:variable>                                     
                                        <xsl:value-of select="substring($abstract,1,500)"/>
                                        <xsl:if test="string-length($abstract) > 500">
                                                <xsl:text> ... </xsl:text>
                                        </xsl:if>
                                </xsl:when>

                                <xsl:otherwise>
                                        <xsl:choose>
                                                <xsl:when test="string-length(/ead:ead/ead:archdesc/ead:scopecontent[1]/ead:p[1]) > 500">
                                                  <xsl:value-of select="concat(substring(/ead:ead/ead:archdesc/ead:scopecontent[1]/ead:p[1], 1, 500), ' ...')"/>
                                                </xsl:when>
                                                <xsl:otherwise>
                                                  <xsl:value-of select="/ead:ead/ead:archdesc/ead:scopecontent[1]/ead:p[1]"/>
                                                </xsl:otherwise>
                                        </xsl:choose>
                                </xsl:otherwise>
                        </xsl:choose>
                </coll_abstract>

                <xsl:if test="/ead:ead/ead:archdesc/ead:did/ead:unitdate">
                        <coll_dates>
                                <xsl:value-of select="/ead:ead/ead:archdesc/ead:did/ead:unitdate"
                                        separator=", "/>
                        </coll_dates>
                </xsl:if>

                <xsl:if test="/ead:ead/ead:archdesc/ead:did/ead:langmaterial">
                        <coll_language>
                                <xsl:value-of
                                        select="/ead:ead/ead:archdesc/ead:did/ead:langmaterial/ead:language/@langcode"
                                />
                        </coll_language>
                </xsl:if>

                <coll_mainagencycode>
                        <xsl:apply-templates
                                select="/ead:ead/ead:eadheader/ead:eadid[1]/@mainagencycode"/>
                </coll_mainagencycode>

                <Archival_Repository>
                        <xsl:value-of
                                select="/ead:ead/ead:eadheader[1]/ead:filedesc[1]/ead:publicationstmt[1]/ead:publisher[1]"
                        />
                </Archival_Repository>

                <Digital_Assets_Available>
                        <xsl:choose>
                                <xsl:when test="//ead:dao[not(@ns2:role = 'Representative-Image')]"
                                        >true</xsl:when>
                                <xsl:otherwise>false</xsl:otherwise>
                        </xsl:choose>
                </Digital_Assets_Available>

                <xsl:apply-templates select="/ead:ead/ead:archdesc/ead:did/ead:origination"
                        mode="creators"/>
                <xsl:apply-templates select="//ead:controlaccess | //ead:origination" mode="facets"/>

        </xsl:template>

        <!-- to exclude some boilerplate text in SIA's control_access -->
        <xsl:template match="ead:controlaccess/ead:head" mode="facets"/>
        <xsl:template match="ead:controlaccess/ead:p" mode="facets"/>

        <xsl:template match="ead:genreform" mode="facets"/>
        <!-- Genreform is omitted. Could also omit Function and UniformTitle (currently included in following template -->

        <xsl:template
                match="ead:corpname | ead:famname | ead:function | ead:geogname | ead:occupation | ead:persname | ead:subject | ead:title"
                mode="facets">
                <!-- strips data delimited by ** (aka role), ## (aka source), ^^ (aka 695 Culture term) and \-\- (aka from subdivision) in AT generated finding aids -->
                <xsl:variable name="subject-string">
                        <xsl:choose>
                                <xsl:when test="contains(., ' **')">
                                        <xsl:value-of select="substring-before(., ' **')"/>
                                </xsl:when>
                                <xsl:when test="contains(., ' ##')">
                                        <xsl:value-of select="substring-before(., ' ##')"/>
                                </xsl:when>
                                <xsl:when test="contains(., ' ^^')">
                                        <xsl:value-of select="substring-before(., ' ^^')"/>
                                </xsl:when>
                                <xsl:when test="matches(., '--')">
                                        <xsl:value-of select="substring-before(., '--')"/>
                                </xsl:when>
                                <xsl:otherwise>
                                        <xsl:value-of select="."/>
                                </xsl:otherwise>
                        </xsl:choose>
                </xsl:variable>
                <xsl:choose>
                        <xsl:when test="self::ead:corpname">
                                <Corporate_Name>
                                        <xsl:value-of select="normalize-space($subject-string)"/>
                                </Corporate_Name>
                        </xsl:when>
                        <xsl:when test="self::ead:famname">
                                <Family_Name>
                                        <xsl:value-of select="normalize-space($subject-string)"/>
                                </Family_Name>
                        </xsl:when>
                        <xsl:when test="self::ead:function">
                                <Function>
                                        <xsl:value-of select="normalize-space($subject-string)"/>
                                </Function>
                        </xsl:when>
                        <xsl:when test="self::ead:geogname">
                                <Geographic_Name>
                                        <xsl:value-of select="normalize-space($subject-string)"/>
                                </Geographic_Name>
                        </xsl:when>
                        <xsl:when test="self::ead:occupation">
                                <Topic>
                                        <xsl:value-of select="normalize-space($subject-string)"/>
                                </Topic>
                        </xsl:when>
                        <xsl:when test="self::ead:persname">
                                <Personal_Name>
                                        <xsl:value-of select="normalize-space($subject-string)"/>
                                </Personal_Name>
                        </xsl:when>
                        <xsl:when test="self::ead:subject[@altrender = 'culture']">
                                <Culture>
                                        <xsl:value-of select="normalize-space($subject-string)"/>
                                </Culture>
                        </xsl:when>
                        <xsl:when test="self::ead:subject[not(@altrender = 'culture')]">
                                <Topic>
                                        <xsl:value-of select="normalize-space($subject-string)"/>
                                </Topic>
                        </xsl:when>
                        <xsl:when test="self::ead:title">
                                <UniformTitle>
                                        <xsl:value-of select="normalize-space($subject-string)"/>
                                </UniformTitle>
                        </xsl:when>
                        <!-- <xsl:otherwise>Name</xsl:otherwise>  -->
                </xsl:choose>

        </xsl:template>

        <xsl:template match="ead:persname | ead:famname | ead:corpname | ead:name" mode="creators">
                <creator>
                        <xsl:value-of select="."/>
                </creator>
        </xsl:template>

        <!-- grab ead title and note fields for indexing -->
        <xsl:template name="titlesAndnotes">
                <xsl:for-each select="/ead:ead/ead:eadheader/ead:profiledesc/ead:creation">
                        <xsl:call-template name="element"/>
               </xsl:for-each>
                
                
                <xsl:for-each select="/ead:ead/ead:archdesc">
                        <xsl:for-each select="ead:did/ead:unittitle">
                                <xsl:call-template name="element"/>
                        </xsl:for-each>
                        <xsl:for-each select="ead:did/*[not(self::ead:unittitle)]">
                                <xsl:call-template name="element"/>
                        </xsl:for-each>
                        <xsl:for-each select="child::*[not(self::ead:did)][not(self::ead:dsc)]">
                                <xsl:call-template name="element"/>
                        </xsl:for-each>
                </xsl:for-each>
                
                <xsl:for-each select="/ead:ead//ead:dsc">
                        <xsl:for-each select=".//ead:c">
                                <xsl:for-each select="ead:did/ead:unittitle">
                                        <xsl:call-template name="element"/>
                                </xsl:for-each>
                                <xsl:for-each select="ead:did/*[not(self::ead:unittitle)]">
                                        <xsl:call-template name="element"/>
                                </xsl:for-each>
                                <xsl:for-each select="child::*[not(self::ead:did)][not(self::ead:c)]">
                                        <xsl:call-template name="element"/>
                                </xsl:for-each>
                        </xsl:for-each>
                </xsl:for-each>
                
        </xsl:template>
        
        <xsl:template name="element">
                <xsl:choose>
                        <xsl:when test="self::ead:unittitle[not(ancestor::ead:dsc)]">
                                <xsl:element name="Collection_Title">
                                        <xsl:call-template name="details"/>
                                </xsl:element>
                        </xsl:when>                       
                        <xsl:when test="self::ead:unittitle[ancestor::ead:dsc]">
                                <xsl:element name="Child_Title">
                                        <xsl:call-template name="details"/>
                                </xsl:element>
                        </xsl:when>
                        <xsl:when test="ancestor::ead:dsc">
                                <xsl:element name="Child_Notes">
                                        <xsl:call-template name="details"/>
                                </xsl:element>
                        </xsl:when>
                        <xsl:otherwise>
                                <xsl:element name="Collection_Notes">
                                        <xsl:call-template name="details"/>
                                </xsl:element>
                        </xsl:otherwise>
                </xsl:choose>
        </xsl:template>
        
        <xsl:template name="details">
                
                <xsl:apply-templates/>
        </xsl:template>
        
        <xsl:template match="ead:head">
                <xsl:apply-templates/>
                <xsl:text>: </xsl:text>
        </xsl:template>
        <xsl:template match="ead:p
                | ead:did//*
                | ead:list//* | ead:chronlist//*
                | ead:controlaccess//*
                | ead:indexentry//* | ead:bibliography//*
                | ead:archref | ead:ref">
                <xsl:apply-templates/>
                <xsl:text> </xsl:text>
        </xsl:template>
        
</xsl:stylesheet>
