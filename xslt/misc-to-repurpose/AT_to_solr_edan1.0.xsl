<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" 
    xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
    xmlns:ns2="http://www.w3.org/1999/xlink" 
    xmlns:ead="urn:isbn:1-931666-22-9"
    xmlns:sova="http://www.myNameSpace.com/myfunctions"
    exclude-result-prefixes="#all" version="2.0">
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
                <xd:b>Created on:</xd:b> January 2nd, 2016</xd:p>
            <xd:p>
                <xd:b>Author:</xd:b> bowmang </xd:p>
            <xd:p>The solr transformation xml</xd:p>
        </xd:desc>
    </xd:doc>
   
    <xsl:output method="xml" 
        version="1.0" encoding="UTF-8"
        omit-xml-declaration="no" standalone="yes" 
        indent="yes" media-type="text/xml"/>
    
    <xsl:strip-space elements="*"/>
    
    
    <xsl:template match="/">
        <xml>
            <add>
                <doc>
                    <xsl:call-template name="descriptiveNonRepeating-section"/>
                    <xsl:call-template name="descriptiveOptional-section"/>
                    <xsl:call-template name="indexedStructured-section"/>
                </doc>
            </add>
        </xml>
    </xsl:template>
    
    <xsl:template name="descriptiveNonRepeating-section">
        <descriptiveNonRepeating>
            <title label="title">
                <xsl:value-of select="/ead:ead/ead:archdesc/ead:did/ead:unittitle"/>
            </title>
            <title_sort>
                <xsl:choose>
                    <xsl:when
                        test="/ead:ead/ead:eadheader/ead:filedesc/ead:titlestmt/ead:titleproper[@type='filing']">
                        <xsl:value-of
                            select="upper-case(normalize-space(/ead:ead/ead:eadheader/ead:filedesc/ead:titlestmt/ead:titleproper[@type='filing']))"
                        />
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of
                            select="upper-case(normalize-space(/ead:ead/ead:eadheader/ead:filedesc/ead:titlestmt/ead:titleproper[not(@type='filing')]/text()))"
                        />
                    </xsl:otherwise>
                </xsl:choose>
            </title_sort>
            <data_source>
                <xsl:value-of select="/ead:ead/ead:archdesc/ead:did/ead:repository/ead:corpname"/>
            </data_source>
            <unit_code>
                <xsl:variable name="uc" select="/ead:ead/ead:archdesc/ead:did/ead:unitid[not(@audience='internal')][not(@type='ark')][1]"/>
                <xsl:variable name="unit_code" select="substring-before($uc, '.')"/>
                <xsl:choose>
                    <xsl:when test="($unit_code)">
                        <xsl:value-of select="$unit_code"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:variable name="filename-of-ead-record"
                            select="sova:getFilename(base-uri(), '/')"/>
                        <xsl:value-of select="substring-before($filename-of-ead-record,'.')"/>
                    </xsl:otherwise>
                </xsl:choose>
            </unit_code>
            <xsl:for-each select="/ead:ead/ead:archdesc/ead:did/ead:unitid[not(@audience='internal')][not(@type='ark')]">
                <record_ID>
                    <xsl:value-of
                        select="concat('sova_', lower-case(normalize-space(/ead:ead/ead:archdesc/ead:did/ead:unitid[not(@audience='internal')][not(@type='ark')][1])))"
                    />
                </record_ID>
            </xsl:for-each>
            <xsl:for-each select="/ead:ead//ead:eadid">
                <record_link>
                    <xsl:value-of select="./@url"/>
                </record_link>
            </xsl:for-each>
            <xsl:if test="//ead:dao">
                <online_media>
                    <xsl:attribute name="mediaCount">
                        <xsl:call-template name="medianum"/>
                    </xsl:attribute>
                    <xsl:for-each select="//ead:dao">
                          <xsl:variable name="damspath" select="substring-after(./@ns2:href,'damspath=')"/>
                        <xsl:variable name="slideshowFirstImage" select="document(
                            concat('http://si-siris09n.si.edu:9020/solr/search/select?q=*:*&amp;sort=p.damsmdm.order_number%20asc%2C%20url%20asc&amp;wt=xml&amp;indent=true&amp;rows=1&amp;fq=p.damsmdm.path_string:%22',$damspath,'%22'))/response/result/doc/str[@name='url']"/>
                        <xsl:choose>
                            <xsl:when test="contains(./@ns2:href,'slideshowViewer')">
                                <media type="slideshowHTML">
                                    <xsl:attribute name="thumbnail">
                                        <xsl:value-of 
                                            select="concat('http://ids.si.edu/ids/deliveryService?id=',$slideshowFirstImage)"/>
                                    </xsl:attribute>
                                    <xsl:attribute name="caption">
                                        <xsl:value-of select="./@ns2:title"/>
                                    </xsl:attribute>
                                    <xsl:value-of select="./@ns2:href"/>
                                </media>
                            </xsl:when>
                            <xsl:otherwise>
                                <media type="Images">
                                    <xsl:attribute name="thumbnail">
                                        <xsl:value-of select="./@ns2:href"/>
                                    </xsl:attribute>
                                    <xsl:attribute name="caption">
                                        <xsl:value-of select="./@ns2:title"/>
                                    </xsl:attribute>
                                    <xsl:value-of select="./@ns2:href"/>
                                </media>
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:for-each>
                </online_media>
            </xsl:if>
        </descriptiveNonRepeating>
    </xsl:template>
    <xsl:template name="descriptiveOptional-section">
        <descriptiveOptional>
            <xsl:for-each select="/ead:ead/ead:archdesc/ead:did/ead:origination">
                <freetext category="name">
                    <xsl:attribute name="label">
                        <xsl:value-of select="@label"/>
                    </xsl:attribute>
                    <xsl:value-of select="."/>
                </freetext>
            </xsl:for-each>
            <xsl:for-each
                select="/ead:ead/ead:archdesc/ead:controlaccess//ead:persname | 
                        /ead:ead/ead:archdesc/ead:controllaccess//ead:famname | 
                        /ead:ead/ead:archdesc/ead:controlaccess//ead:corpname | 
                        /ead:ead/ead:archdesc/ead:controlaccess//ead:name">
                <freetext category="name" label="name">
                    <xsl:value-of select="."/>
                </freetext>
            </xsl:for-each>
            <xsl:for-each
                select="/ead:ead/ead:archdesc/ead:controlaccess//ead:function | 
                        /ead:ead/ead:archdesc/ead:controlaccess//ead:occupation | 
                        /ead:ead/ead:archdesc/ead:controlaccess//ead:title">
                <!-- title here is a uniform title as a subject -->
                <freetext category="topic" label="topic">
                    <xsl:value-of select="."/>
                </freetext>
            </xsl:for-each>
            <xsl:for-each select="/ead:ead/ead:archdesc/ead:controlaccess//ead:geogname">
                <freetext category="place" label="place">
                    <xsl:value-of select="."/>
                </freetext>
            </xsl:for-each>
            <freetext category="objectType" label="object type">Archival materials</freetext>
            
            <freetext category="dataSource" label="Data source">
                <xsl:value-of select="/ead:ead/ead:archdesc/ead:did/ead:repository/ead:corpname"/>
            </freetext>
            
            <xsl:for-each select="/ead:ead/ead:archdesc/ead:did/ead:physdesc[not(ead:extent)]">
                <freetext category="notes">
                    <xsl:attribute name="label">
                        <xsl:value-of select="@label"/>
                    </xsl:attribute>
                    <xsl:call-template name="multipartNote"/>
                </freetext>
            </xsl:for-each>
            <xsl:for-each select="/ead:ead/ead:archdesc/ead:did/ead:physdesc[ead:extent]">
                <freetext category="notes" label="Physical description">
                    <xsl:value-of select="ead:extent[1]"/>
                    <xsl:if test="ead:extent[2]">
                        <xsl:text> (</xsl:text>
                        <xsl:value-of select="ead:extent[2] | ead:physfacet | ead:dimensions" separator=", "/>
                        <xsl:text>)</xsl:text>
                    </xsl:if>
                </freetext>
            <xsl:for-each select="/ead:ead/ead:archdesc/ead:did/ead:abstract">
                <freetext category="notes">
                    <xsl:attribute name="label">
                        <xsl:choose>
                            <xsl:when test="@label">
                                <xsl:value-of select="@label"/>
                            </xsl:when>
                            <xsl:otherwise>Abstract</xsl:otherwise>
                        </xsl:choose>
                    </xsl:attribute>
                    <xsl:value-of select="."/>
                </freetext>
            </xsl:for-each>
            <!-- NCK 4/20/2016: Physdesc notes and Abstracts (from the ead:did) are handled elsewhere. If any other, additional notes are required, add to for-each selection. Then, provide a default value for label attribute.  multipartNote template handles notes with multi-part elements, like lists. -->
                <xsl:for-each
                select="/ead:ead/ead:archdesc/ead:scopecontent/*[not(self::ead:head)] |
                /ead:ead/ead:archdesc/ead:bioghist/*[not(self::ead:head)] |
                /ead:ead/ead:archdesc/ead:prefercite/*[not(self::ead:head)] |
                /ead:ead/ead:archdesc/ead:accessrestrict/*[not(self::ead:head)]
                ">
                <freetext category="notes">
                    <xsl:attribute name="label">
                        <xsl:choose>
                            <xsl:when test="../ead:head">
                                <xsl:value-of select="../ead:head"/>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:if test="name(..) = 'scopecontent'">Scope and Contents</xsl:if>
                                <xsl:if test="name(..) = 'bioghist'">Biographical/Historical note</xsl:if>
                                <xsl:if test="name(..) = 'prefercite'">Cite As</xsl:if>
                                <xsl:if test="name(..) = 'accessrestrict'">Restrictions</xsl:if>
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:attribute>
                    <xsl:call-template name="multipartNote"/>
                </freetext>
            </xsl:for-each>
 
            </xsl:for-each>
            <xsl:for-each select="/ead:ead/ead:archdesc/ead:did/ead:unitdate">
                <freetext category="date">
                    <xsl:attribute name="label">
                        <xsl:value-of select="concat(./@type,' dates' )"/>
                    </xsl:attribute>
                    <xsl:value-of select="."/>
                </freetext>
            </xsl:for-each>
            <xsl:for-each select="/ead:ead/ead:archdesc/ead:controlaccess//ead:subject">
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
                        <!--   keep double-dash terms in freetext.  dashes separated here by space because xsl wants it that way.
                                                        <xsl:when test="matches(., ' - - ')">
                                                        <xsl:value-of select="substring-before(., ' - - ')"/>
                                                        </xsl:when>
                                                -->
                        <xsl:otherwise>
                            <xsl:value-of select="."/>
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:variable>
                <xsl:choose>
                    <xsl:when test="self::ead:subject[@altrender = 'culture']">
                        <freetext category="culture" label="culture">
                            <xsl:value-of select="normalize-space($subject-string)"/>
                        </freetext>
                    </xsl:when>
                    <xsl:when test="self::ead:subject[not(@altrender = 'culture')]">
                        <freetext category="topic" label="topic">
                            <xsl:value-of select="normalize-space($subject-string)"/>
                        </freetext>
                    </xsl:when>
                </xsl:choose>
            </xsl:for-each>
        </descriptiveOptional>
    </xsl:template>
    <xsl:template name="indexedStructured-section">
        <indexedStructured>
	    <usage_flag>SuppressFromCSC</usage_flag>
            <!-- strips data delimited by ** (aka role), ## (aka source), ^^ (aka 695 Culture term) and \-\- (aka from subdivision) in AT generated finding aids -->
            <xsl:for-each select="//ead:controlaccess//ead:subject">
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
                    <xsl:when test="self::ead:subject[@altrender = 'culture']">
                        <culture>
                            <xsl:value-of select="normalize-space($subject-string)"/>
                        </culture>
                    </xsl:when>
                    <xsl:when test="self::ead:subject[not(@altrender = 'culture')]">
                        <topic>
                            <xsl:value-of select="normalize-space($subject-string)"/>
                        </topic>
                    </xsl:when>
                </xsl:choose>
            </xsl:for-each>
            <xsl:for-each select="//ead:origination">
                <name>
                    <xsl:value-of select="."/>
                </name>
            </xsl:for-each>
            <xsl:for-each
                select="//ead:controlaccess//ead:persname | //ead:controllaccess//ead:famname | //ead:controlaccess//ead:corpname | //ead:controlaccess//ead:name">
                <name>
                    <xsl:value-of select="."/>
                </name>
            </xsl:for-each>
            <xsl:for-each
                select="//ead:controlaccess//ead:function | //ead:controlaccess//ead:occupation | //ead:controlaccess//ead:title">
                <!-- title here is a uniform title as a subject -->
                <topic>
                    <xsl:value-of select="."/>
                </topic>
            </xsl:for-each>
            <xsl:for-each select="//ead:controlaccess//ead:geogname">
                <place>
                    <xsl:value-of select="."/>
                </place>
            </xsl:for-each>
            <xsl:for-each select="/ead:ead/ead:archdesc/ead:did/ead:unitdate">
                <date>
                    <xsl:value-of select="."/>
                </date>
            </xsl:for-each>
            <object_type>Archival materials</object_type>
        </indexedStructured>
        
        
    </xsl:template>
    
    <xsl:template name="medianum">
        <xsl:value-of select="count(//ead:dao)"/>
    </xsl:template>
    
   
    <xsl:template name="multipartNote">
        <xsl:choose>
            <xsl:when test="self::ead:p">
                <xsl:value-of select="."/>
            </xsl:when>
            <xsl:when test="self::ead:list[@type='deflist']">
                <xsl:if test="ead:head | ead:listhead">
                    <xsl:value-of select="ead:head | ead:listhead" separator=", "/>
                    <xsl:text>: </xsl:text>
                </xsl:if>
                <xsl:value-of select="ead:defitem/node()" separator=", "/>
            </xsl:when>
            <xsl:when test="self::ead:list[@type='ordered']">
                <xsl:if test="ead:head | ead:listhead">
                    <xsl:value-of select="ead:head | ead:listhead" separator=", "/>
                    <xsl:text>: </xsl:text>
                </xsl:if>
                <xsl:value-of select="node()" separator=", "/>
            </xsl:when>
            <xsl:when test="self::ead:chronlist">
                <xsl:if test="ead:head | ead:listhead">
                    <xsl:value-of select="ead:head | ead:listhead" separator=", "/>
                    <xsl:text>: </xsl:text>
                </xsl:if>
                <xsl:for-each select="ead:chronitem">
                    <xsl:value-of select="./ead:date"/>
                    <xsl:text>: </xsl:text>
                    <xsl:value-of select="./ead:eventgrp/node() | ./ead:event" separator=", "/>
                    <xsl:if test="not(position()=last())">
                        <xsl:text>; </xsl:text>
                    </xsl:if>
                </xsl:for-each>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="."/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>
</xsl:stylesheet>
