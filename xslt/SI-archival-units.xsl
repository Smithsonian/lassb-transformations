<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
    xmlns:ns2="http://www.w3.org/1999/xlink" xmlns:ead="urn:isbn:1-931666-22-9"
    exclude-result-prefixes="xs xsl xd ead ns2" version="2.0">
    <xd:doc scope="stylesheet">
        <xd:desc>
            <xd:p><xd:b>Created on:</xd:b> Jul 24, 2012</xd:p>
            <xd:p><xd:b>Author:</xd:b> custerm</xd:p>
            <xd:p/>
            <xd:p><xd:b>Updated on:</xd:b> Nov 15, 2017</xd:p>
            <xd:p><xd:b>Author:</xd:b> kennedyn</xd:p>
            <xd:p/>
        </xd:desc>
    </xd:doc>

<!-- NCK: SIA's unit acronym is generated from their @repositorycode; AT generated EAD does not have this attribute, so uses the substring -->
    <xsl:variable name="SI-unit-acronym">
        <xsl:choose>
            <xsl:when test="/ead:ead/ead:archdesc[1]/ead:did[1]/ead:unitid[@repositorycode = 'DSI-AI']">
                <xsl:text>SIA</xsl:text>
                </xsl:when>
            <xsl:otherwise>
                <xsl:value-of
                    select="substring-before(/ead:ead/ead:archdesc[1]/ead:did[1]/ead:unitid[1], '.')"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:variable>


  

    <!-- SIL information:
        (from d. shaw)
        Since the materials in AT for the Libraries are probably rare, I’m going to suggest we use the Dibner Library information instead, and the staff there (Lilla & Kirsten) can help direct any questions about collections in other Libraries’ units to the appropriate person. I just talked with Kirsten and she said she thought this would be a good solution, and she and Lilla are used to fielding questions out of the blue about the collections anyway. So please use this information for the Libraries:
 
URL:  http://library.si.edu/libraries/dibner
Address: The Dibner Library of the History of Science and Technology Smithsonian Institution Libraries P.O. Box 37012 NMAH 1041, MRC 672 Smithsonian Institution Washington, DC 20013-7012
Phone: (202) 633-3872
Email: dibnerlibrary@si.edu -->

    <xsl:variable name="archive-url">
        <xsl:choose>
            <xsl:when test="$SI-unit-acronym = 'AAA'">http://www.aaa.si.edu/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'AAG'">http://www.gardens.si.edu/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'ACMA'">http://www.anacostia.si.edu/Collections/ArchiveCollection/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'CFCH'">http://www.folklife.si.edu/archive/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'EEPA'">http://africa.si.edu/collection/eliot-elisofon-photographic-archives/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'FSA'">http://www.asia.si.edu/research/archives.asp</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'HSFA'">www.anthropology.si.edu/naa</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'NAA'">www.anthropology.si.edu/naa</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'NASM'">http://airandspace.si.edu/research/resources/archives/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'NMAAHC'">http://nmaahc.si.edu/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'NMAH'">http://americanhistory.si.edu/archives/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'NMAI'">http://nmai.si.edu/explore/collections/archive/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'NPG'">http://www.npg.si.edu/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SAPA'">http://www.americanart.si.edu/research/</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIA'">http://siarchives.si.edu</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIL-AA'">http://library.si.edu/libraries/african-art</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIL-AAPG'">http://library.si.edu/libraries/american-art-portrait-gallery</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIL-CH'">http://library.si.edu/libraries/cooper-hewitt-smithsonian-design-library</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIL-CL'">http://library.si.edu/libraries/cullman</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIL-DL'">http://library.si.edu/libraries/dibner-library-history-science-and-technology</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIL-FSMC'">http://library.si.edu/libraries/freer-sackler</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIL-NPM'">http://library.si.edu/libraries/national-postal-museum-library</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIL-RA'">http://library.si.edu/libraries/research-annex</xsl:when>
            <xsl:when test="$SI-unit-acronym = 'SIL-RR'">http://library.si.edu/libraries/air-and-space</xsl:when>
            <xsl:otherwise/>
        </xsl:choose>
    </xsl:variable>


</xsl:stylesheet>
