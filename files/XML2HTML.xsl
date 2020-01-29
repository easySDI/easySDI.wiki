<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:gmd="http://www.isotc211.org/2005/gmd" 
                xmlns:sdi="http://www.easysdi.org/2011/sdi"
                xmlns:gco="http://www.isotc211.org/2005/gco"
                xmlns:xlink="http://www.w3.org/1999/xlink"
                xmlns:ext="http://www.depth.ch/2008/ext"
                xmlns:date="http://exslt.org/dates-and-times"
		extension-element-prefixes="date"  exclude-result-prefixes="xsl gmd sdi gco xlink ext date">

	<!-- Encodage des rÃ©sultats -->
	<xsl:output encoding="utf-8" method="html" media-type="text/html" indent="yes" omit-xml-declaration="yes"/>
		
		<xsl:param name="catalog" select="catalog"/>
		<xsl:param name="view" select="view"/>
		<xsl:param name="preview" select="preview"/>
		<xsl:param name="type" select="type" />

	<xsl:template match="Metadata">	
		<!-- Variable Declaration -->
		<xsl:variable name="logo">
			<xsl:value-of select="./sdi:Metadata/sdi:objecttype/@code" />
		</xsl:variable>
		<xsl:variable name="account-logo">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:ex_Resource/sdi:ex_Organism/sdi:ex_Logo/@path" />
		</xsl:variable>
		<xsl:variable name="account-logo-width">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:ex_Resource/sdi:ex_Organism/sdi:ex_Logo/@width" />
		</xsl:variable>
		<xsl:variable name="account-logo-height">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:ex_Resource/sdi:ex_Organism/sdi:ex_Logo/@height" />
		</xsl:variable>
		<xsl:variable name="language">
			<xsl:value-of select="./sdi:Metadata/@user_lang" />
		</xsl:variable>
		<xsl:variable name="title">
			<xsl:value-of select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:citation/gmd:CI_Citation/gmd:title/gco:CharacterString" />
		</xsl:variable>
		<xsl:variable name="idMetadata">
			<xsl:value-of select="./gmd:MD_Metadata/gmd:fileIdentifier/gco:CharacterString" />
		</xsl:variable>
		<xsl:variable name="abstract">
			<xsl:value-of
				select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:abstract/gco:CharacterString" />
		</xsl:variable>	
		<xsl:variable name="creationDate">
			<xsl:value-of
				select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:citation/gmd:CI_Citation/gmd:date/gmd:CI_Date[gmd:dateType/gmd:CI_DateTypeCode/@codeListValue='creation']/gmd:date/gco:Date" />
		</xsl:variable>
		<xsl:variable name="opendata">
			<xsl:for-each select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:descriptiveKeywords/gmd:MD_Keywords/gmd:keyword">
				<xsl:variable name="keyword"><xsl:value-of  select="gco:CharacterString"/></xsl:variable>
				<xsl:if test="string-length($keyword) != 0">
					<xsl:if test="$keyword='données ouvertes'">
						<xsl:value-of  select="gco:CharacterString"/>
					</xsl:if>                                   
				</xsl:if>
			</xsl:for-each>
		</xsl:variable>
		<!--<xsl:if test="string-length($opendata) != 0">
			<xsl:value-of  select="$opendata" />
		</xsl:if>
		<xsl:variable name="opendata">
			<xsl:value-of
				select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:resourceConstraints/gmd:MD_Constraints/gmd:useLimitation/gco:CharacterString" />
		</xsl:variable>-->
		<!-- File Variables -->
		<xsl:variable name="published">
			<xsl:value-of select="./sdi:Metadata/sdi:product/@published" />
		</xsl:variable>
		<xsl:variable name="available">
			<xsl:value-of select="./sdi:Metadata/sdi:product/@available" />
		</xsl:variable>
		<xsl:variable name="filesize">
			<xsl:value-of select="./sdi:Metadata/sdi:product/@file_size" />
		</xsl:variable>
		<xsl:variable name="filetype">
			<xsl:value-of select="./sdi:Metadata/sdi:product/@file_type" />
		</xsl:variable>		
		<xsl:variable name="datemetadata">
			<xsl:value-of select="./gmd:MD_Metadata/gmd:dateStamp/gco:Date" />
		</xsl:variable>
		<xsl:variable name="datetimemetadata">
			<xsl:value-of select="./gmd:MD_Metadata/gmd:dateStamp/gco:DateTime" />
		</xsl:variable>
		<xsl:variable name="sheetview">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:action/sdi:sheetview/sdi:link" />
		</xsl:variable>
		<xsl:variable name="exportpdf">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:action/sdi:exportpdf/sdi:link" />
		</xsl:variable>
		<xsl:variable name="exportxml">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:action/sdi:exportxml/sdi:link" />
		</xsl:variable>
		<xsl:variable name="extraction">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:action/sdi:extraction/sdi:html" />
		</xsl:variable>
		<xsl:variable name="addtomap">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:action/sdi:addtomap/sdi:onclick" />
		</xsl:variable>
		<xsl:variable name="download">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:action/sdi:download/sdi:link" />
		</xsl:variable>
		<xsl:variable name="downloadright">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:action/sdi:downloadright/sdi:tooltip/@username" />
		</xsl:variable>
		<xsl:variable name="view">
			<xsl:value-of select="./sdi:ExtendedMetadata/sdi:action/sdi:view/sdi:link" />
		</xsl:variable>
		
		<!-- Dates -->
		<xsl:variable name="datetimecreated">
			<xsl:value-of select="./sdi:Metadata/sdi:object/@metadata_created" />
		</xsl:variable>
		<xsl:variable name="datecreated">
			<xsl:choose>
				<xsl:when test="$datetimecreated !='0000-00-00T00:00:00'">
					<xsl:value-of select="date:day-in-month($datetimecreated)"/>
					<xsl:text>/</xsl:text>
					<xsl:value-of select="date:month-in-year($datetimecreated)"/>
					<xsl:text>/</xsl:text>
					<xsl:value-of select="date:year($datetimecreated)"/>
					<xsl:text/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:variable name="datetimeupdated">
			<xsl:value-of select="./sdi:Metadata/sdi:object/@metadata_updated" />
		</xsl:variable>
		<xsl:variable name="dateupdated">
			<xsl:choose>
				<xsl:when test="$datetimeupdated !='0000-00-00T00:00:00'">
					<xsl:value-of select="date:day-in-month($datetimeupdated)"/>
					<xsl:text>/</xsl:text>
					<xsl:value-of select="date:month-in-year($datetimeupdated)"/>
					<xsl:text>/</xsl:text>
					<xsl:value-of select="date:year($datetimeupdated)"/>
					<xsl:text/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:variable name="datetimepublished">
			<xsl:value-of select="./sdi:Metadata/sdi:object/@metadata_published" />
		</xsl:variable>
		<xsl:variable name="datepublished">
			<xsl:choose>
				<xsl:when test="$datetimepublished !='0000-00-00T00:00:00'">
					<xsl:value-of select="date:day-in-month($datetimepublished)"/>
					<xsl:text>.</xsl:text>
					<xsl:value-of select="date:month-in-year($datetimepublished)"/>
					<xsl:text>.</xsl:text>
					<xsl:value-of select="date:year($datetimepublished)"/>
					<xsl:text/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>

		<!-- Helpers -->
		<xsl:variable name="smallcase" select="'abcdefghijklmnopqrstuvwxyz'" />
		<xsl:variable name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />
		<link rel="stylesheet" href="media/easysdi/catalog/css/metadata.css" type="text/css" />
		<link rel="stylesheet" href="media/easysdi/catalog/css/basic-jquery-slider.css" type="text/css" />
		<link rel="stylesheet" href="media/easysdi/catalog/css/layout.css" type="text/css" />
		<link rel="stylesheet" href="media/easysdi/catalog/css/responsiveslides.css" type="text/css" />
		<link rel="stylesheet" href="media/easysdi/catalog/css/tipTip.css" type="text/css" />

		<xsl:choose>
			<xsl:when test="$type = 'result'">
				<div class="row">
					<div class="metadata-result">
						<!-- Logo of the different geoproducts -->
						<div class="metadata-logo">
							<img  alt="" title="" class="metadata-img">
								<xsl:choose>
										<xsl:when test="string-length($account-logo) > 0">
											<xsl:attribute name="src"><xsl:value-of select="$account-logo" /></xsl:attribute>
									
										</xsl:when >
										<xsl:otherwise>			
											<xsl:variable name="pointOfContact">
												<xsl:value-of select="./gmd:MD_Metadata/gmd:contact/gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:electronicMailAddress/gco:CharacterString" />
											</xsl:variable>	
											<xsl:variable name="pointOfContactDomain">
												<xsl:value-of  select="substring-after($pointOfContact,'@')" />
											</xsl:variable>		
											<xsl:attribute name="src">
												<xsl:call-template name="ContactImgResource">
													<xsl:with-param name="contact" select="$pointOfContactDomain" />
												</xsl:call-template>
											</xsl:attribute>		
										</xsl:otherwise >
									</xsl:choose>

								</img>
						</div>
						<!-- Description of the Metadata -->
						<div class="metadata-desc">
							<h4>
								<xsl:value-of  select="$title" />										
							</h4>
							<p>
								<xsl:value-of  select="substring($abstract,1,200)" />										
								 [...]
							</p>
								
							<!-- Metadata: Summary Information -->
							
							<!-- Date -->
							<!-- Link und Download -->
							<div class="metadata-links">
								<span class="metadata-info"><xsl:comment/>
									<xsl:if test="string-length($opendata) != 0">
										<xsl:text>  </xsl:text><img src="media/easysdi/catalog/images/openlicense.png" title="OpenData" />
									</xsl:if>
								</span>
								<span class="metadata-info"><xsl:comment/>
									<xsl:if test="string-length($extraction) != 0">
									<span title="Donnée commandable" class="btn btn-command-info btn-mini"><xsl:comment/></span>
									</xsl:if>
								</span>
								<span class="metadata-link">
									<a>
											<xsl:attribute name="title">Accédez aux informations détaillées</xsl:attribute>
											<xsl:attribute name="class">btn btn-detail btn-mini</xsl:attribute>	
											
											<xsl:attribute name="href">index.php?option=com_easysdi_catalog&amp;view=sheet&amp;guid=<xsl:value-of select="$idMetadata" />&amp;lang=fr-FR&amp;catalog=<xsl:value-of select="$catalog" />&amp;type=complete&amp;preview=search_list&amp;</xsl:attribute>
											<xsl:if test="$preview = 'map'">
												<xsl:attribute name="target">
														<xsl:text>blank</xsl:text>
												</xsl:attribute>
											</xsl:if>
											<xsl:text disable-output-escaping="yes"> VOIR LA FICHE</xsl:text>
									</a>
								</span>
								<xsl:choose>
									<xsl:when test="string-length($download) > 0">
											<span class="metadata-link">
												<a>
													<xsl:attribute name="title">Télécharger<!--<xsl:text> (</xsl:text>
													<xsl:value-of select="translate($filetype,$smallcase,$uppercase)" />
													<xsl:text>, </xsl:text>
													<xsl:value-of select="round($filesize*0.001)" />
													<xsl:text> Ko)</xsl:text>--></xsl:attribute>
													<xsl:attribute name="class">btn btn-download btn-mini</xsl:attribute>		
													<xsl:attribute name="target">
														<xsl:text>blank</xsl:text>
													</xsl:attribute>
													<xsl:attribute name="href">
														<xsl:value-of  select="$download" />
													</xsl:attribute>
													
													<xsl:text> TÉLÉCHARGER</xsl:text>
												</a>
											</span>
									</xsl:when >
									<xsl:when test="string-length($downloadright) > 0">
											<span class="metadata-link">
												<a>
													<xsl:attribute name="title">Pour accéder au téléchargement, merci de contacter : <xsl:value-of select="$downloadright" /></xsl:attribute>
													<xsl:attribute name="class">btn btn-download btn-mini</xsl:attribute>	
													
													<xsl:text> TÉLÉCHARGER</xsl:text>
												</a>
											</span>
									</xsl:when >
								</xsl:choose>
								<xsl:if test="string-length($view) != 0 and ($preview != 'map')">
									<span class="metadata-link">
										<a>
											<xsl:attribute name="title">Prévisualisation géographique</xsl:attribute>
											<xsl:attribute name="class">btn btn-add btn-mini</xsl:attribute>
												<xsl:attribute name="target">
														<xsl:text>blank_preview</xsl:text>
													</xsl:attribute>
											<xsl:attribute name="href"><xsl:value-of  select="$view" /></xsl:attribute>
											
											<xsl:text> PRÉVISUALISER</xsl:text>
										</a>
									</span>
								</xsl:if>
								<xsl:if test="string-length($addtomap) != 0 and ($preview = 'map')">
									<span class="metadata-link">
										<a>
											<xsl:attribute name="title">Ajouter a la carte</xsl:attribute>
											<xsl:attribute name="class">btn btn-add btn-mini</xsl:attribute>
												<xsl:attribute name="target">
														<xsl:text>blank_preview</xsl:text>
													</xsl:attribute>
											<xsl:attribute name="onclick"><xsl:value-of disable-output-escaping="yes" select="$addtomap" /></xsl:attribute>
											<xsl:text>AJOUTER A LA CARTE</xsl:text>
										</a>
									</span>
								</xsl:if>
							</div>
						</div>
					</div>
				</div>
			</xsl:when >
			<xsl:otherwise>
				<div class="page-header">
			<h2>GeoCatalogue17</h2>
			</div>
				<xsl:if test="$preview = 'search_list'">
					<script>
						document.write('<a href="javascript:window.history.back();" class="history-back">retour a la recherche</a>');
					</script>
					<br /><br />
				</xsl:if>
				<div id="doc">
						<!-- Title of the metadata -->
					<div id="hd">
						<ul id="md_menu">
							<xsl:if test="string-length($opendata) != 0">
								<xsl:text>  </xsl:text> <img src="media/easysdi/catalog/images/openlicense.png" title="OpenData" class="img-opendata"/> 
							</xsl:if>
							<span class="metadata-links">
								 <span class="metadata-link"><a class="btn btn-download btn-mini" href="{$exportxml}">XML</a></span>
						 		 <span class="metadata-link"><a class="btn btn-download btn-mini" href="{$exportpdf}" >PDF</a></span>
						  		<xsl:choose>
									<xsl:when test="string-length($download) > 0">
											<span class="metadata-link">
												<a>
													<xsl:attribute name="title">Télécharger<!--<xsl:text> (</xsl:text>
													<xsl:value-of select="translate($filetype,$smallcase,$uppercase)" />
													<xsl:text>, </xsl:text>
													<xsl:value-of select="round($filesize*0.001)" />
													<xsl:text> Ko)</xsl:text>--></xsl:attribute>
													<xsl:attribute name="class">btn btn-download btn-mini</xsl:attribute>		
													<xsl:attribute name="target">
														<xsl:text>blank</xsl:text>
													</xsl:attribute>
													<xsl:attribute name="href">
														<xsl:value-of  select="$download" />
													</xsl:attribute>
													
													<xsl:text> TÉLÉCHARGER</xsl:text>
												</a>
											</span>
									</xsl:when >
									<xsl:when test="string-length($downloadright) > 0">
											<span class="metadata-link">
												<a>
													<xsl:attribute name="title">Pour accéder au téléchargement, merci de contacter : <xsl:value-of select="$downloadright" /></xsl:attribute>
													<xsl:attribute name="class">btn btn-download btn-mini</xsl:attribute>	
													
													<xsl:text> TÉLÉCHARGER</xsl:text>
												</a>
											</span>
									</xsl:when >
								</xsl:choose>
								<xsl:if test="string-length($view) != 0 and ($preview != 'map')">
									<span class="metadata-link">
										<a>
											<xsl:attribute name="title">Prévisualisation géographique</xsl:attribute>
											<xsl:attribute name="class">btn btn-add btn-mini</xsl:attribute>
												<xsl:attribute name="target">
														<xsl:text>blank_preview</xsl:text>
													</xsl:attribute>
											<xsl:attribute name="href"><xsl:value-of  select="$view" /></xsl:attribute>
											
											<xsl:text> PRÉVISUALISER</xsl:text>
										</a>
									</span>
								</xsl:if>
						  
						 
						</span>					  
						</ul>
					</div>
			  
					<div id="bd">

						<div class="md_left">
								<div id="title" >
									<div class="metadata-logo">
										<img  alt="" title="" class="metadata-img">
										<xsl:choose>
										<xsl:when test="string-length($account-logo) > 0">
											<xsl:attribute name="src"><xsl:value-of select="$account-logo" /></xsl:attribute>
									
										</xsl:when >
										<xsl:otherwise>			
											<xsl:variable name="pointOfContact">
												<xsl:value-of select="./gmd:MD_Metadata/gmd:contact/gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:electronicMailAddress/gco:CharacterString" />
											</xsl:variable>	
											<xsl:variable name="pointOfContactDomain">
												<xsl:value-of  select="substring-after($pointOfContact,'@')" />
											</xsl:variable>		
											<xsl:attribute name="src">
												<xsl:call-template name="ContactImgResource">
													<xsl:with-param name="contact" select="$pointOfContactDomain" />
												</xsl:call-template>
											</xsl:attribute>		
										</xsl:otherwise >
										</xsl:choose>
										</img>
									</div>
									
									<div class="metadata-desc">
									<h4 style="font-weight:600"><xsl:value-of select="$title"/></h4>
										<xsl:if test="string-length($abstract) > 0">   
										<div id="description" ><xsl:comment/>
												<xsl:call-template name="nl2br">
													<xsl:with-param name="chaine"><xsl:value-of  select="$abstract"/></xsl:with-param>
												</xsl:call-template>
										</div>
										</xsl:if>
										<xsl:if test="string-length($abstract) = 0">   
										<br /><br /><br /><br />
										</xsl:if>
									</div>
								</div>
							  
							  <div id="details">
								<xsl:if test="string-length(./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:spatialRepresentationType/gmd:MD_SpatialRepresentationTypeCode/@codeListValue) > 0">   
								<div class="md_line">
								  <div class="md_att_title">Type de données</div>
								  <div class="md_att_content">
										<xsl:call-template name="spatialRepresentationTypeCodeFR">
											<xsl:with-param name="spatialRepresentationTypeCode" select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:spatialRepresentationType/gmd:MD_SpatialRepresentationTypeCode/@codeListValue" />
										</xsl:call-template>
								  </div>
								</div>
								</xsl:if>
								
								
								
								<xsl:if test="count(./gmd:MD_Metadata/gmd:distributionInfo/gmd:MD_Distribution) > 0">
									<div class="md_line">
										<div class="md_att_title">Accès en ligne</div>
										<div class="md_att_content"><xsl:comment/>
											<xsl:for-each select="./gmd:MD_Metadata/gmd:distributionInfo/gmd:MD_Distribution/gmd:transferOptions">
												<xsl:for-each select="gmd:MD_DigitalTransferOptions/gmd:onLine">
													<xsl:if test="gmd:CI_OnlineResource/gmd:linkage/gmd:URL">
														<xsl:variable name="url">
															<xsl:value-of select="gmd:CI_OnlineResource/gmd:linkage/gmd:URL"/>															
														</xsl:variable>
														<xsl:variable name="href">
															<xsl:if test="not(contains($url, '//'))">http://</xsl:if><xsl:value-of select="gmd:CI_OnlineResource/gmd:linkage/gmd:URL"/>															
														</xsl:variable>
														<a class="linked_metadata" target="_blank" href="{$href}">
															<xsl:value-of  select="substring($url,1,40)"/>
															<xsl:if test="string-length($url) > 40">[...]</xsl:if>
														</a>
													</xsl:if>
													<xsl:if test="gmd:CI_OnlineResource/gmd:linkage/gco:CharacterString">
														<xsl:variable name="url"><xsl:comment/>
															<xsl:value-of select="gmd:CI_OnlineResource/gmd:linkage/gco:CharacterString" />
														</xsl:variable>
														<a class="linked_metadata" target="_blank" href="{gmd:CI_OnlineResource/gmd:linkage/gco:CharacterString}">
														<xsl:value-of  select="substring($url,1,40)"/>
														<xsl:if test="string-length($url) > 40">[...]</xsl:if>
														</a>
													</xsl:if>
													<xsl:variable name="protocol">
														<xsl:value-of select="gmd:CI_OnlineResource/gmd:protocol/gco:CharacterString" />
													</xsl:variable>
													<xsl:variable name="descAccess">
														<xsl:value-of select="gmd:CI_OnlineResource/gmd:description/gco:CharacterString" />
													</xsl:variable>													
													<xsl:if test="string-length($protocol) > 0">
													 - 
														<xsl:call-template name="LinkType">
															<xsl:with-param name="chaine">
																<xsl:value-of  select="$protocol"/>
															</xsl:with-param>
													 	</xsl:call-template>
													</xsl:if>
													<xsl:if test="string-length($descAccess) > 0">
														 : <xsl:value-of  select="$descAccess"/>
													</xsl:if>
												
													<xsl:if test = "not (position()=last())"><br /> </xsl:if>
												</xsl:for-each>
												<xsl:if test = "not (position()=last())"><br /> </xsl:if>
											</xsl:for-each>
										</div>
									</div>
								</xsl:if>
								<xsl:if test="count(./sdi:ExtendedMetadata/sdi:applications/sdi:application) > 0">
									<div class="md_line">
										<div class="md_att_title">Application(s) associée(s)</div>
											<div class="md_att_content">
												<xsl:for-each select="./sdi:ExtendedMetadata/sdi:applications/sdi:application">
													<xsl:variable name="url">
														<xsl:value-of select="." />
														<xsl:if test="string-length(@options)>0 ">?<xsl:value-of select="@options" /></xsl:if>
													</xsl:variable>
													<a class="linked_metadata" target="_blank" href="{$url}">
														<xsl:value-of  select="substring($url,1,40)"/>
														<xsl:if test="string-length($url) > 40">[...]</xsl:if>
													</a>
													<xsl:if test="@name">
														(<xsl:value-of  select="@name"/>)
													</xsl:if>
												<xsl:if test = "not (position()=last())"><br /> </xsl:if>
												</xsl:for-each>
											</div>
										</div>
								</xsl:if>
								
							  </div>

							<div id="accordions">
								<!--<a href="#" class="expandcollapse btn btn-mini pull-right" state="1" > Tout ouvrir</a>-->
								<div class="accordion-heading"> <a class="accordion-toggle collapsed" href="#item1" data-toggle="collapse"><h3>Contraintes d'accès et d'utilisation</h3></a> </div>
								<div id="item1" class="accordion-body collapse">
									<div class="accordion-inner"><xsl:comment/>
										<xsl:for-each select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:resourceConstraints">
											<xsl:if test="string-length(gmd:MD_LegalConstraints/gmd:useLimitation/gco:CharacterString) > 0">  
												<div class="md_line">
												  <div class="md_att_title">Limites d'utilisation</div>
												  <div class="md_att_content toLinkify"><xsl:value-of  select="gmd:MD_LegalConstraints/gmd:useLimitation/gco:CharacterString"/></div>
												</div>
											</xsl:if>
											<xsl:if test="string-length(gmd:MD_LegalConstraints/gmd:useConstraints/gmd:MD_RestrictionCode/@codeListValue) > 0">                
												<div class="md_line">
												  <div class="md_att_title">Contraintes d'utilisation</div>
												  <div class="md_att_content toLinkify">
													<xsl:call-template name="constraintsTypeTemplateFR">
														<xsl:with-param name="constraintsTypeCode" select="gmd:MD_LegalConstraints/gmd:useConstraints/gmd:MD_RestrictionCode/@codeListValue" />
													</xsl:call-template>
												  </div>
												</div>
											</xsl:if>
											<xsl:if test="string-length(gmd:MD_LegalConstraints/gmd:accessConstraints/gmd:MD_RestrictionCode/@codeListValue) > 0">                
												<div class="md_line">
												  <div class="md_att_title">Contraintes d'accès</div>
												  <div class="md_att_content toLinkify">
													<xsl:call-template name="constraintsTypeTemplateFR">
														<xsl:with-param name="constraintsTypeCode" select="gmd:MD_LegalConstraints/gmd:accessConstraints/gmd:MD_RestrictionCode/@codeListValue" />
													</xsl:call-template>
												  </div>
												</div>
											</xsl:if>
											<xsl:if test="string-length(gmd:MD_LegalConstraints/gmd:otherConstraints/gco:CharacterString) > 0">                
												<div class="md_line">
												  <div class="md_att_title">Autres contraintes</div>
												  <div class="md_att_content toLinkify">
													<xsl:call-template name="nl2br">
														<xsl:with-param name="chaine">
															<xsl:value-of  select="gmd:MD_LegalConstraints/gmd:otherConstraints/gco:CharacterString"/>
														</xsl:with-param>
													</xsl:call-template>
												  </div>
												</div>
											</xsl:if>
										</xsl:for-each>
									</div>     
								</div>

								<div class="accordion-heading"> <a class="accordion-toggle collapsed" href="#item2" data-toggle="collapse"><h3>Compléments techniques</h3></a></div>
								<div id="item2" class="accordion-body collapse">
									<div class="accordion-inner">
										<xsl:if test="count(./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:spatialResolution) > 0">
											<div class="md_line"><xsl:comment/>
											  <xsl:for-each select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:spatialResolution">
												<xsl:if test="string-length(gmd:MD_Resolution/gmd:distance/gco:Distance)>0">
													<div class="md_att_title">Résolution </div>
													<div class="md_att_content"><xsl:comment/>
													<xsl:for-each select="gmd:MD_Resolution/gmd:distance">
														<xsl:value-of disable-output-escaping="yes" select="gco:Distance"/> (m)
														<xsl:if test = "not (position()=last())">, </xsl:if>   
													</xsl:for-each>
													</div>
												</xsl:if>    
												<xsl:if test="string-length(gmd:MD_Resolution/gmd:equivalentScale/gmd:MD_RepresentativeFraction/gmd:denominator/gco:Integer)>0">
													<div class="md_att_title">Échelle(s)</div>
													 <div class="md_att_content toLinkify">
													<xsl:for-each select="gmd:MD_Resolution/gmd:equivalentScale">
														<xsl:text>1:</xsl:text>
														<xsl:value-of disable-output-escaping="yes" select="gmd:MD_RepresentativeFraction/gmd:denominator/gco:Integer"/> 
														<xsl:if test = "not (position()=last())"><br /> </xsl:if>   								
													</xsl:for-each>
													</div>
												</xsl:if>
											  </xsl:for-each>	
											</div>
										</xsl:if>
										<xsl:if test="string-length(./gmd:MD_Metadata/gmd:referenceSystemInfo/gmd:MD_ReferenceSystem/gmd:referenceSystemIdentifier/gmd:RS_Identifier/gmd:code/gco:CharacterString) > 0">
											<div class="md_line">
											  <div class="md_att_title">Système de projection</div>
											  <div class="md_att_content">
												<xsl:value-of  select="./gmd:MD_Metadata/gmd:referenceSystemInfo/gmd:MD_ReferenceSystem/gmd:referenceSystemIdentifier/gmd:RS_Identifier/gmd:code/gco:CharacterString"/>
											  </div>
											</div>
										</xsl:if>

										<xsl:if test="count(./gmd:MD_Metadata/gmd:distributionInfo/gmd:MD_Distribution/gmd:distributionFormat/gmd:MD_Format) > 0 ">
											<div class="md_line">
												  <div class="md_att_title">Format(s)</div>
												  <div class="md_att_content">
												  <xsl:for-each select="./gmd:MD_Metadata/gmd:distributionInfo/gmd:MD_Distribution/gmd:distributionFormat">
														<xsl:value-of  select="gmd:MD_Format/gmd:name/gco:CharacterString"/><xsl:comment/>
														<xsl:if test = "string-length(gmd:MD_Format/gmd:version/gco:CharacterString) > 0">(<xsl:value-of  select="gmd:MD_Format/gmd:version/gco:CharacterString"/>) </xsl:if>                                        
														<xsl:if test = "not (position()=last())">, </xsl:if>    
												  </xsl:for-each>
												</div>
											</div>
										</xsl:if>
										   
										<xsl:if test="string-length(./gmd:MD_Metadata/gmd:dataQualityInfo/gmd:DQ_DataQuality/gmd:lineage/gmd:LI_Lineage/gmd:statement/gco:CharacterString) > 0">                                                
											<div class="md_line">
											  <div class="md_att_title">Généalogie</div>
											  <div class="md_att_content toLinkify nl2br">
												<xsl:call-template name="nl2br">
												<xsl:with-param name="chaine">
														<xsl:value-of  select="./gmd:MD_Metadata/gmd:dataQualityInfo/gmd:DQ_DataQuality/gmd:lineage/gmd:LI_Lineage/gmd:statement/gco:CharacterString"/>
												</xsl:with-param>
											</xsl:call-template>
											  </div>
											</div>
										</xsl:if>

										<xsl:if test="./gmd:MD_Metadata/gmd:dataQualityInfo/gmd:DQ_DataQuality/gmd:report/gmd:DQ_DomainConsistency/gmd:result/gmd:DQ_ConformanceResult/gmd:pass/gco:Boolean=0 or ./gmd:MD_Metadata/gmd:dataQualityInfo/gmd:DQ_DataQuality/gmd:report/gmd:DQ_DomainConsistency/gmd:result/gmd:DQ_ConformanceResult/gmd:pass/gco:Boolean=1">
											<div class="md_line">
											  <div class="md_att_title">Donnée conforme a la spécification</div>
											  <div class="md_att_content toLinkify nl2br">
												<xsl:call-template name="bool2str">
												<xsl:with-param name="chaine">
														<xsl:value-of  select="./gmd:MD_Metadata/gmd:dataQualityInfo/gmd:DQ_DataQuality/gmd:report/gmd:DQ_DomainConsistency/gmd:result/gmd:DQ_ConformanceResult/gmd:pass/gco:Boolean"/>
												</xsl:with-param>
											</xsl:call-template>
											  </div>
											</div>
										</xsl:if>
										
										<xsl:if test="count(./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:citation/gmd:CI_Citation/gmd:date/gmd:CI_Date/gmd:dateType/gmd:CI_DateTypeCode[@codeListValue='creation']) > 0 ">
											<div class="md_line">
												<div class="md_att_title">Date de création</div>
												<div class="md_att_content">
															<xsl:variable name="mydate" select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:citation/gmd:CI_Citation/gmd:date/gmd:CI_Date[gmd:dateType/gmd:CI_DateTypeCode/@codeListValue='creation']/gmd:date/gco:Date"/>
															<xsl:call-template name="dateTemplateFR">
																<xsl:with-param name="datevar" select="$mydate" />
															</xsl:call-template>
												</div>
											</div>
										</xsl:if>

										
										<xsl:if test="count(./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:citation/gmd:CI_Citation/gmd:date/gmd:CI_Date/gmd:dateType/gmd:CI_DateTypeCode[@codeListValue='publication']) > 0 ">
											<div class="md_line">
												<div class="md_att_title">Date de publication</div>
												<div class="md_att_content">
															<xsl:variable name="mydate" select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:citation/gmd:CI_Citation/gmd:date/gmd:CI_Date[gmd:dateType/gmd:CI_DateTypeCode/@codeListValue='publication']/gmd:date/gco:Date"/>
															<xsl:call-template name="dateTemplateFR">
																<xsl:with-param name="datevar" select="$mydate" />
															</xsl:call-template>
												</div>
											</div>
										</xsl:if>
										
										
										<xsl:if test="count(./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:citation/gmd:CI_Citation/gmd:date/gmd:CI_Date/gmd:dateType/gmd:CI_DateTypeCode[@codeListValue='revision']) > 0 ">
											<div class="md_line">
												<div class="md_att_title">Dernière mise à jour</div>
												<div class="md_att_content">
													<xsl:variable name="mydate" select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:citation/gmd:CI_Citation/gmd:date/gmd:CI_Date[gmd:dateType/gmd:CI_DateTypeCode/@codeListValue='revision']/gmd:date/gco:Date"/>
													<xsl:call-template name="dateTemplateFR">
																<xsl:with-param name="datevar" select="$mydate" />
															</xsl:call-template>
												</div>
											</div>
										</xsl:if>
										
						 
											
											<div class="md_line">
											  <div class="md_att_title">Thématique</div>
											  <div class="md_att_content">
												<xsl:for-each select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:topicCategory">
													<xsl:call-template name="categoryCodeTemplateFR">
														<xsl:with-param name="categoryCode" select="gmd:MD_TopicCategoryCode" />
													</xsl:call-template>
													<xsl:if test = "not (position()=last())">, </xsl:if>    
												</xsl:for-each>
											  </div>
											</div>
										
											<xsl:if test="count(./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:descriptiveKeywords/gmd:MD_Keywords/gmd:keyword) > 0 ">
											<div class="md_line">
											  	<div class="md_att_title">Mots-clés</div>
											  	<div class="md_att_content">
											  	<xsl:for-each select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:descriptiveKeywords/gmd:MD_Keywords/gmd:keyword">
													<xsl:value-of  select="gco:CharacterString"/><xsl:comment/>
													<xsl:if test = "not (position()=last())">, </xsl:if>                                        
											 	 </xsl:for-each>
												</div>
											</div>
											</xsl:if>
										
									</div>
								</div>

							  <div class="accordion-heading"> <a class="accordion-toggle collapsed" href="#item3" data-toggle="collapse"><h3>Informations sur la métadonnée</h3></a></div>
								<div id="item3" class="accordion-body collapse">
									<div class="accordion-inner">
										<div class="md_line">
										  <div class="md_att_title">ID</div>
										  <div class="md_att_content" id="md_id_text"><xsl:value-of disable-output-escaping="yes" select="./gmd:MD_Metadata/gmd:fileIdentifier/gco:CharacterString"/></div>
										</div>
										<div class="md_line">
										  <div class="md_att_title">Date de création</div>
											<xsl:choose>  
												<xsl:when test="$datecreated != 'NaN/NaN/NaN'">
													<div class="md_att_content"><xsl:value-of select="$datecreated" /></div>
												</xsl:when>
												<xsl:otherwise>			
														<xsl:variable name="mydate" select="./gmd:MD_Metadata/gmd:dateStamp/gco:Date"/>
														<div class="md_att_content">
														<xsl:call-template name="dateTemplateFR">
															<xsl:with-param name="datevar" select="$mydate" />
														</xsl:call-template>
														</div>
												</xsl:otherwise>
											</xsl:choose>
										</div>	
										<xsl:if test="$dateupdated != 'NaN/NaN/NaN'">
											<div class="md_line">
											  <div class="md_att_title">Date de dernière mise à jour</div>
											  <div class="md_att_content"><xsl:value-of select="$dateupdated" /></div>
											</div>
										</xsl:if>

										<div class="md_line">
											<div class="md_att_title">URL</div>
											<div class="md_att_content" id="md_url"><a class="linked_metadata" target="_blank" href="{$sheetview}">Lien direct sur cette fiche détail</a></div>
										</div>
										
										<xsl:choose>  
												<xsl:when test="count(./gmd:MD_Metadata/gmd:contact)>0">
													<div class="md_line">
													  <div class="md_att_title">Contact pour la métadonnée</div>
													  <div class="md_att_content"><xsl:comment/>
													  	<xsl:for-each select="./gmd:MD_Metadata/gmd:contact">
															<xsl:call-template name="addressTemplateFR">
															</xsl:call-template>
														</xsl:for-each>	
													  </div>
													</div>
												</xsl:when>
											</xsl:choose>
										
									</div>
								</div>
							</div>
						</div>

						<div class="md_right">
							<div id="slideshow" class="rslides_container">
								<ul class="rslides rslides1">
									  <xsl:for-each select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:graphicOverview">
											<li>
												<xsl:if test="contains(./gmd:MD_BrowseGraphic/gmd:fileName/gco:CharacterString,'http')">
													<img  src="{./gmd:MD_BrowseGraphic/gmd:fileName/gco:CharacterString}" title="aperçu"/>
												</xsl:if>
												<xsl:if test="string-length(./gmd:MD_BrowseGraphic/gmd:fileName/gmd:MI_Identifier/gmd:code/gco:CharacterString) > 0">
													<img  src="{./gmd:MD_BrowseGraphic/gmd:fileName/gmd:MI_Identifier/gmd:code/gco:CharacterString}" title="aperçu"/>
												</xsl:if>
											</li>
									  </xsl:for-each>
								</ul>
							</div>
							
							<xsl:if test="string-length($extraction) != 0">
							<div class="box command">
							  <h3 class="command" rel="tooltip" data-original-title="Commander cette donnée : ajouter cette donnée au panier en définissant les parametres de commande">Commander cette donnée</h3>
							  <div class="box_content">
							 	 <xsl:value-of disable-output-escaping="yes" select="$extraction" />
							  </div>
							</div>
								
							</xsl:if>
							<xsl:if test="./sdi:Metadata/sdi:product/@available = '1'   and ./sdi:Metadata/sdi:product/@published = '1'">
								<div class="btn_action">
									<a href="index.php?tmpl=component&amp;option=com_easysdi_shop&amp;task=downloadAvailableProduct&amp;cid={./sdi:Metadata/sdi:product}&amp;toolbar=0&amp;print=1" class="btn input-block-level btn-download btn-large withtooltips" title="Télécharger la donnée"> Télécharger</a>
								</div>
							</xsl:if>
							
							<xsl:if test="./sdi:Metadata/sdi:product/@orderable = '1'   and ./sdi:Metadata/sdi:product/@published = '1'">
								<div class="btn_action">	
									 <a href="index.php?option=com_easysdi_shop&amp;view=shop&amp;Itemid=152&amp;firstload=1&amp;fromStep=1&amp;cid[]={./sdi:Metadata/sdi:product}" class="btn input-block-level btn-command btn-large withtooltips" title="Commander la donnée"> Commander</a>
								</div>
							</xsl:if>
							
							<div class="box contact">
							  <h3 class="people" rel="tooltip" data-original-title="Votre contact pour des questions concernant le contenu et les caractéristiques des données.">Gestionnaire</h3>
							  <div class="box_content"><xsl:comment/>
							  <xsl:choose>  
								<xsl:when test="count(./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:pointOfContact) >0">
									<xsl:for-each select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:pointOfContact">
										<xsl:call-template name="addressTemplateFR">
										</xsl:call-template>
										<br />
									</xsl:for-each>	
								</xsl:when>
							  </xsl:choose>
							  </div>
							</div>
							
							<xsl:if test="count(./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:extent) > 0">
								<div class="box box-extent">  
									
									<h3 class="etendue" rel="tooltip" data-original-title="Étendue géographique de couverture de la donnée">Étendue géographique</h3>
									<div class="box_content">
										<div id="map" class="olMap"></div>	
									</div>
								</div>
								<br />
							</xsl:if>
							
							<!-- couches enfant -->
							<xsl:if test="count(./sdi:ExtendedMetadata/sdi:links/sdi:children/sdi:child) > 0">
								  <div class="box">
									<h3 class="donnees" rel="tooltip" data-original-title="Liste des données associées">Données associées</h3>
									  <xsl:for-each select="./sdi:ExtendedMetadata/sdi:links/sdi:children/sdi:child">
										  <xsl:variable name = "complete_layer_md_url" ><xsl:value-of disable-output-escaping="yes" select="./sdi:link"/></xsl:variable>
										  <a class="linked_metadata" href="{$complete_layer_md_url}"><xsl:value-of select="./@title"/></a><br/>
									  </xsl:for-each>
								  </div>
							</xsl:if>

							<!-- couches parent -->
							<xsl:if test="count(./sdi:ExtendedMetadata/sdi:links/sdi:parents/sdi:parent) > 0">
								  <div class="box">
									<h3 class="donnees" rel="tooltip" data-original-title="Série de Données">Série de Données associée</h3>
									  <xsl:for-each select="./sdi:ExtendedMetadata/sdi:links/sdi:parents/sdi:parent">
										  <xsl:variable name = "complete_layer_md_url" ><xsl:value-of disable-output-escaping="yes" select="./sdi:link"/></xsl:variable>
										  <a class="linked_metadata" href="{$complete_layer_md_url}"><xsl:value-of select="./@title"/></a><br/>
									  </xsl:for-each>
								  </div>
							</xsl:if>
							

						</div><!-- END RIGHT -->
					</div>
				</div>  
				<xsl:variable name="myscripts">
				<script type='text/javascript' src='/media/easysdi/catalog/lib/responsiveslides.min.js'><xsl:comment/></script>
				<script type='text/javascript' src='http://openlayers.org/api/OpenLayers.js'><xsl:comment/></script>

				<script>
						jQuery.noConflict();
						(function( $ ) {
							$(function() {
							//***********************

						   $(document).ready(function(){
						     $('[rel="tooltip"]').tooltip();
						  });	

						//************************
						});
						})(jQuery);

						map = new OpenLayers.Map('map', { controls: [new OpenLayers.Control.Zoom()] });																	
						var ol_wms = new OpenLayers.Layer.OSM();
						map.addLayer(ol_wms);
						var maxouest = '';
						var maxsud = '';
						var maxest = '';
						var maxnord = '';
						var box = new OpenLayers.Layer.Vector("Emprise");
						
						<xsl:for-each select="./gmd:MD_Metadata/gmd:identificationInfo/gmd:MD_DataIdentification/gmd:extent">
								<xsl:if test="gmd:EX_Extent/gmd:geographicElement/gmd:EX_GeographicBoundingBox">
											
									var ouest = parseFloat("<xsl:value-of select="gmd:EX_Extent/gmd:geographicElement/gmd:EX_GeographicBoundingBox/gmd:westBoundLongitude/gco:Decimal" />".replace(',','.'));
									var sud =   parseFloat("<xsl:value-of select="gmd:EX_Extent/gmd:geographicElement/gmd:EX_GeographicBoundingBox/gmd:southBoundLatitude/gco:Decimal" />".replace(',','.'));
									var est =   parseFloat("<xsl:value-of select="gmd:EX_Extent/gmd:geographicElement/gmd:EX_GeographicBoundingBox/gmd:eastBoundLongitude/gco:Decimal" />".replace(',','.'));
									var nord =  parseFloat("<xsl:value-of select="gmd:EX_Extent/gmd:geographicElement/gmd:EX_GeographicBoundingBox/gmd:northBoundLatitude/gco:Decimal" />".replace(',','.'));
									<xsl:text disable-output-escaping="yes">					
									if ((maxouest=='')||(maxouest > ouest)){maxouest=ouest};
									if ((maxsud=='')||(maxsud>sud)){maxsud=sud};
									if ((maxest=='')||(est>maxest)){maxest=est};
									if ((maxnord=='')||(nord>maxnord)){maxnord=nord};</xsl:text>
																										
									var emprise = new OpenLayers.Bounds(ouest, sud, est,nord);
												
									emrpise = emprise.transform(new OpenLayers.Projection("EPSG:4326"),map.getProjectionObject());
													
									var boite = new OpenLayers.Feature.Vector(emprise.toGeometry());
													
									box.addFeatures(boite);
									

								</xsl:if>
						</xsl:for-each> 

					map.addLayer(box);
					nav = new OpenLayers.Control.Navigation({'zoomWheelEnabled': false});
					map.addControl(nav);	

					var bounds = new OpenLayers.Bounds(maxouest, maxsud, maxest,maxnord);;
					map.zoomToExtent(bounds.transform(new OpenLayers.Projection("EPSG:4326"),map.getProjectionObject()));

				</script>
				<script>
					//affiche le slideshow
 					jQuery.noConflict();
						(function( $ ) {$(function () {
						
						$(".rslides").responsiveSlides(
						{
							nav: true
						}
						);
 					});})(jQuery);
				</script>
		</xsl:variable>
		<xsl:copy-of select="$myscripts" />
			</xsl:otherwise>
		</xsl:choose>
	
	</xsl:template>
		
	<xsl:template match="gmd:CI_Date/gmd:date">
		<xsl:value-of disable-output-escaping="yes" select="date:day-in-month(gco:Date)"/>.<xsl:value-of disable-output-escaping="yes" select="date:month-in-year(gco:Date)"/>.<xsl:value-of disable-output-escaping="yes" select="date:year(gco:Date)"/>
	</xsl:template>
	
	<xsl:template name="bool2str">
		<xsl:param name="chaine"/>
		<xsl:choose>
			<xsl:when test="$chaine = 0">
				<xsl:text>Faux</xsl:text>
			</xsl:when>
			<xsl:when test="$chaine = 1">
				<xsl:text>Vrai</xsl:text>
			</xsl:when>												
			<xsl:otherwise>
				<xsl:value-of disable-output-escaping="yes" select="$chaine"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="LinkType">
		<xsl:param name="chaine"/>
		<xsl:choose>
			<xsl:when test="$chaine = 'WWW:LINK-1.0-http--link'">
				<xsl:text>Lien Web</xsl:text>
			</xsl:when>
			<xsl:when test="$chaine = 'WWW:LINK-1.0-http--related'">
				<xsl:text>Lien Web</xsl:text>
			</xsl:when>
			<xsl:when test="$chaine = 'OGC:TJS-1.0.0-http-get-data'">
				<xsl:text>WebService TJS</xsl:text>
			</xsl:when>
			<xsl:when test="$chaine = 'OGC:WMS-1.1.1-http-get-map'">
				<xsl:text>WebService WMS</xsl:text>
			</xsl:when>
			<xsl:when test="$chaine = 'WWW:DOWNLOAD-1.0-http--download'">
				<xsl:text>Lien de téléchargement</xsl:text>
			</xsl:when>
			<xsl:when test="$chaine = 'planned'">
				<xsl:text>En projet</xsl:text>
			</xsl:when>
			<xsl:when test="$chaine = 'required'">
				<xsl:text>Données à générer ou à actualiser</xsl:text>
			</xsl:when>
			<xsl:when test="$chaine = 'underDevelopment'">
				<xsl:text>Données en cours de traitement</xsl:text>
			</xsl:when>													
			<xsl:otherwise>
				<xsl:value-of disable-output-escaping="yes" select="$chaine"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	<xsl:template name="ProgressCodeTemplateFR">
		<xsl:param name="ProgressCode"/>
		<xsl:choose>
			<xsl:when test="$ProgressCode = 'completed'">
				<xsl:text>Complet</xsl:text>
			</xsl:when>
			<xsl:when test="$ProgressCode = 'historicalArchive'">
				<xsl:text>Archive historique</xsl:text>
			</xsl:when>
			<xsl:when test="$ProgressCode = 'obsolete'">
				<xsl:text>Données ayant perdu toute actualité</xsl:text>
			</xsl:when>
			<xsl:when test="$ProgressCode = 'onGoing'">
				<xsl:text>En cours</xsl:text>
			</xsl:when>
			<xsl:when test="$ProgressCode = 'planned'">
				<xsl:text>En projet</xsl:text>
			</xsl:when>
			<xsl:when test="$ProgressCode = 'required'">
				<xsl:text>Données à générer ou à actualiser</xsl:text>
			</xsl:when>
			<xsl:when test="$ProgressCode = 'underDevelopment'">
				<xsl:text>Données en cours de traitement</xsl:text>
			</xsl:when>													
			<xsl:otherwise>
				<xsl:text>Inconnue</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	<!-- Template DataTypeCodeFR -->
	<xsl:template name="DataTypeCodeTemplateFR">
		<xsl:param name="DataTypeCode"/>
		<xsl:choose>
			<xsl:when test="$DataTypeCode = 'class'">
				<xsl:text>classe</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'codelist'">
				<xsl:text>Liste de codes</xsl:text>	
			</xsl:when>	
			<xsl:when test="$DataTypeCode = 'enumeration'">
				<xsl:text>Enumération</xsl:text>	
			</xsl:when>	
			<xsl:when test="$DataTypeCode = 'codelistElement'">
				<xsl:text>Elément d'une liste</xsl:text>	
			</xsl:when>		
			<xsl:when test="$DataTypeCode = 'abstractClass'">
				<xsl:text>Classe abstraite</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'aggregatedClass'">
				<xsl:text>Classe globale</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'specifiedClass'">
				<xsl:text>Classe spécifique</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'datatypeClass'">
				<xsl:text>Classe d'un type de données</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'interfaceClass'">
				<xsl:text>Classe d'interface</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'unionClass'">
				<xsl:text>Classe d'union</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'metaClass'">
				<xsl:text>Métaclasse</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'typeClass'">
				<xsl:text>Classe de type</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'characterString'">
				<xsl:text>Texte libre</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'integer'">
				<xsl:text>Entier</xsl:text>
			</xsl:when>
			<xsl:when test="$DataTypeCode = 'association'">
				<xsl:text>Association</xsl:text>
			</xsl:when>	
			<xsl:otherwise>
				<xsl:text/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- Template ObligationCodeFR -->
	<xsl:template name="obligationCodeTemplateFR">
		<xsl:param name="obligationCode"/>
		<xsl:choose>
			<xsl:when test="$obligationCode = 'optional'">
				<xsl:text>Optionnel</xsl:text>
			</xsl:when>
			<xsl:when test="$obligationCode = 'mandatory'">
				<xsl:text>Obligatoire</xsl:text>	
			</xsl:when>	
			<xsl:when test="$obligationCode = 'conditionnal'">
				<xsl:text>Conditionnel</xsl:text>	
			</xsl:when>			
			<xsl:otherwise>
				<xsl:text/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- Template CompressionCode -->
	<xsl:template name="CompressionCodeTemplateFR">
		<xsl:param name="CompressionCode"/>
		<xsl:choose>
			<xsl:when test="$CompressionCode = 'JPEG'">
				<xsl:text>JPEG</xsl:text>
			</xsl:when>
			<xsl:when test="$CompressionCode = 'LZ77'">
				<xsl:text>LZ77</xsl:text>	
			</xsl:when>	

			<xsl:otherwise>
				<xsl:text>Inconnu</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- Template CharacterSetFR -->
	<xsl:template name="CharacterSetTemplateFR">
		<xsl:param name="CharacterSetCode"/>
		<xsl:choose>
			<xsl:when test="$CharacterSetCode = 'usc2'">
				<xsl:text>Jeu de caractères universel à 16 bits, basé sur la norme ISO 10646</xsl:text>
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'usc4'">
				<xsl:text>Jeu de caractères universel à 32 bits, basé sur la norme ISO 10646</xsl:text>	
			</xsl:when>	
			<xsl:when test="$CharacterSetCode = 'utf7'">
				<xsl:text>Jeu de caractères universel à 7 bits, de taille variable, basé sur la norme ISO 10646</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'utf8'">
				<xsl:text>Jeu de caractères universel à 8 bits, de taille variable, basé sur la norme ISO 10646</xsl:text>	
			</xsl:when>	
			<xsl:when test="$CharacterSetCode = 'utf16'">
				<xsl:text>Jeu de caractères universel à 16 bits, de taille variable, basé sur la norme ISO 10646</xsl:text>	
			</xsl:when>	
			<xsl:when test="$CharacterSetCode = '8859part1'">
				<xsl:text>ISO/IEC 8859-1, TI - jeux de caractères graphiques codés sur un seul octet - partie 1 : alphabet latin nÂ°1</xsl:text>	
			</xsl:when>		
			<xsl:when test="$CharacterSetCode = '8859part2'">
				<xsl:text>ISO/IEC 8859-2, TI - jeux de caractères graphiques codés sur un seul octet - partie 2 : alphabet latin nÂ°2</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = '8859part3'">
				<xsl:text>ISO/IEC 8859-3, TI - jeux de caractères graphiques codés sur un seul octet - partie 3 : alphabet latin nÂ°3</xsl:text>	
			</xsl:when>	
			<xsl:when test="$CharacterSetCode = '8859part4'">
				<xsl:text>ISO/IEC 8859-4, TI - jeux de caractères graphiques codés sur un seul octet - partie 4 : alphabet latin nÂ°4</xsl:text>	
			</xsl:when>	
			<xsl:when test="$CharacterSetCode = '8859part5'">
				<xsl:text>ISO/IEC 8859-5, TI - jeux de caractères graphiques codés sur un seul octet - partie 5 : alphabet latin / cyrillique</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = '8859part6'">
				<xsl:text>ISO/IEC 8859-6, TI - jeux de caractères graphiques codés sur un seul octet - partie 6 : alphabet latin / arabe</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = '8859part7'">
				<xsl:text>ISO/IEC 8859-7, TI - jeux de caractères graphiques codés sur un seul octet - partie 7 : alphabet latin / grec</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = '8859part8'">
				<xsl:text>ISO/IEC 8859-8, TI - jeux de caractères graphiques codés sur un seul octet - partie 8 : alphabet latin / hébreu</xsl:text>	
			</xsl:when>	
			<xsl:when test="$CharacterSetCode = '8859part9'">
				<xsl:text>ISO/IEC 8859-9, TI - jeux de caractères graphiques codés sur un seul octet - partie 9 : alphabet latin nÂ°5</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = '8859part11'">
				<xsl:text>ISO/IEC 8859-11, TI - jeux de caractères graphiques codés sur un seul octet - partie 11 : alphabet latin / thaÃ¯</xsl:text>	
			</xsl:when>	
			<xsl:when test="$CharacterSetCode = '8859part14'">
				<xsl:text>ISO/IEC 8859-14, TI - jeux de caractères graphiques codés sur un seul octet - partie 14 : alphabet latin nÂ°8 (celtique)</xsl:text>	
			</xsl:when>	
			<xsl:when test="$CharacterSetCode = '8859part15'">
				<xsl:text>ISO/IEC 8859-15, TI - jeux de caractères graphiques codés sur un seul octet - partie 15 : alphabet latin nÂ°9</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'jis'">
				<xsl:text>Jeu de codes japonais pour la transmission informatique</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'shiftJIS'">
				<xsl:text>Jeu de codes japonais pour les ordinateurs MS-DOS</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'eucJP'">
				<xsl:text>Jeu de codes japonais pour les ordinateurs UNIX</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'usAscii'">
				<xsl:text>Code ASCII des Etats-Unis (ISO 646 US)</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'ebcdic'">
				<xsl:text>Jeu de codes pour unité centrale IBM</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'eucKR'">
				<xsl:text>Jeu de codes coréen</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'big5'">
				<xsl:text>Jeu de codes chinois traditionnel, utilisé à TaÃ¯wan, Hong Kong et en dâ€™autres lieux</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = '8859part10'">
				<xsl:text>ISO/IEC 8859-10, TI - jeux de caractères graphiques codés sur un seul octet - partie 10 : alphabet latin nÂ°6</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = '8859part13'">
				<xsl:text>ISO/IEC 8859-13, TI - jeux de caractères graphiques codés sur un seul octet - partie 13 : alphabet latin nÂ°7</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = '8859part16'">
				<xsl:text>ISO/IEC 8859-16, TI - jeux de caractères graphiques codés sur un seul octet - partie 16 : alphabet latin nÂ°10</xsl:text>	
			</xsl:when>
			<xsl:when test="$CharacterSetCode = 'GB2312'">
				<xsl:text>Jeu de caractères chinois simplifié</xsl:text>	
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>Innconu</xsl:text>
			</xsl:otherwise>
		</xsl:choose>


	</xsl:template>

	<!-- Template MaintenanceFrequencyCodeFR -->
	<xsl:template name="maintenanceFrequencyCodeTemplateFR">
		<xsl:param name="maintenanceFrequencyCode"/>
		<xsl:choose>
			<xsl:when test="$maintenanceFrequencyCode = 'continual'">

			</xsl:when>
			<xsl:when test="$maintenanceFrequencyCode = 'daily'">
				<xsl:text>Quotidienne</xsl:text>	
			</xsl:when>		
			<xsl:when test="$maintenanceFrequencyCode = 'weekly'">
				<xsl:text>Hebdomadaire</xsl:text>
			</xsl:when>
			<xsl:when test="$maintenanceFrequencyCode = 'fortnightly'">
				<xsl:text>Bimensuelle</xsl:text>	
			</xsl:when>	
			<xsl:when test="$maintenanceFrequencyCode = 'monthly'">
				<xsl:text>Mensuelle</xsl:text>
			</xsl:when>
			<xsl:when test="$maintenanceFrequencyCode = 'quarterly'">
				<xsl:text>Trimestrielle</xsl:text>	
			</xsl:when>	
			<xsl:when test="$maintenanceFrequencyCode = 'biannually'">
				<xsl:text>Semestrielle</xsl:text>
			</xsl:when>
			<xsl:when test="$maintenanceFrequencyCode = 'annually'">
				<xsl:text>Annuelle</xsl:text>	
			</xsl:when>	
			<xsl:when test="$maintenanceFrequencyCode = 'asNeeded'">
				<xsl:text>Au besoin</xsl:text>
			</xsl:when>
			<xsl:when test="$maintenanceFrequencyCode = 'irregular'">
				<xsl:text>Irrégulière</xsl:text>	
			</xsl:when>	
			<xsl:when test="$maintenanceFrequencyCode = 'notPlanned'">
				<xsl:text>Non planifiée</xsl:text>
			</xsl:when>
			<xsl:when test="$maintenanceFrequencyCode = 'unknown'">
				<xsl:text>Inconnue</xsl:text>
			</xsl:when>	
			<xsl:when test="$maintenanceFrequencyCode = 'userDefined'">
				<xsl:text>Définie par l'utilisateur</xsl:text>
			</xsl:when>	
			<xsl:otherwise>
				<xsl:value-of disable-output-escaping="yes" select="$maintenanceFrequencyCode"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
    
    	<!-- Template modelTypeCodeFR -->
	<xsl:template name="modelTypeCodeFR">
		<xsl:param name="modelTypeCode"/>
		<xsl:choose>
			<xsl:when test="$modelTypeCode = 'featuredescription'">
				<xsl:text>(Description des objets)</xsl:text>	
			</xsl:when>		
			<xsl:when test="$modelTypeCode = 'umldiagram'">
				<xsl:text>(Diagramme UML)</xsl:text>
			</xsl:when>		
			<xsl:when test="$modelTypeCode = 'entityrelationshipmodel'">
				<xsl:text>(Modèle entité-relation)</xsl:text>
			</xsl:when>		
			<xsl:when test="$modelTypeCode = 'interlis1'">
				<xsl:text>(Interlis 1)</xsl:text>
			</xsl:when>		
			<xsl:when test="$modelTypeCode = 'interlis2'">
				<xsl:text>(Interlis 2)</xsl:text>
			</xsl:when>		
			<xsl:when test="$modelTypeCode = 'gml'">
				<xsl:text>(GML)</xsl:text>
			</xsl:when>		
			<xsl:when test="$modelTypeCode = 'other'">
				<xsl:text></xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of disable-output-escaping="yes" select="$modelTypeCode"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="maintenanceTypeTemplateFR">
		<xsl:param name="maintenanceTypeCode"/>
		<xsl:choose>
			<xsl:when test="$maintenanceTypeCode = 'continual'">
				<xsl:text>Mise à jour en continu</xsl:text>
			</xsl:when>
			<xsl:when test="$maintenanceTypeCode = 'notPlanned'">
				<xsl:text>Mise à jour non planifiée</xsl:text>
			</xsl:when>
			<xsl:when test="$maintenanceTypeCode = 'unknown'">
				<xsl:text>Mise à jour Inconnue</xsl:text>	
			</xsl:when>	
			<xsl:otherwise>
				<xsl:text>Mise à jour périodique</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>				

	<xsl:template name="constraintsTypeTemplateFR">
		<xsl:param name="constraintsTypeCode"/>
		<xsl:choose>
			<xsl:when test="$constraintsTypeCode = 'copyright'">
				<xsl:text>Droit d'auteur</xsl:text>
			</xsl:when>
			<xsl:when test="$constraintsTypeCode = 'patent'">
				<xsl:text>Brevet</xsl:text>
			</xsl:when>
			<xsl:when test="$constraintsTypeCode = 'patentPending'">
				<xsl:text>Brevet en instance</xsl:text>
			</xsl:when>
			<xsl:when test="$constraintsTypeCode = 'trademark'">
				<xsl:text>Marque de com</xsl:text>
			</xsl:when>
			<xsl:when test="$constraintsTypeCode = 'license'">
				<xsl:text>Licence</xsl:text>
			</xsl:when>
			<xsl:when test="$constraintsTypeCode = 'intellectualPropertyRights'">
				<xsl:text>Droit de propriété intellectuelle</xsl:text>
			</xsl:when>
			<xsl:when test="$constraintsTypeCode = 'restricted'">
				<xsl:text>Restreint</xsl:text>
			</xsl:when>
			<xsl:when test="$constraintsTypeCode = 'otherRestrictions'">
				<xsl:text>Autres restrictions</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>?</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>				

	<xsl:template name="languageISOCodeTemplateFR">
		<xsl:param name="languageISOCode"/>
		<xsl:choose>
			<xsl:when test="$languageISOCode = 'ger'">
				<xsl:text>Allemand</xsl:text>
			</xsl:when>
			<xsl:when test="$languageISOCode = 'fre'">
				<xsl:text>Français</xsl:text>
			</xsl:when>
			<xsl:when test="$languageISOCode = 'fra'">
				<xsl:text>Français</xsl:text>
			</xsl:when>
			<xsl:when test="$languageISOCode = 'eng'">
				<xsl:text>Anglais</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>Autre langue</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>	

	<xsl:template name="dateTypeCodeTemplateFR">
		<xsl:param name="dateTypeCode"/>
		<xsl:choose>
			<xsl:when test="$dateTypeCode = 'publication'">
				<xsl:text>Publication</xsl:text>
			</xsl:when>
			<xsl:when test="$dateTypeCode = 'creation'">
				<xsl:text>Création</xsl:text>
			</xsl:when>
			<xsl:when test="$dateTypeCode = 'revision'">
				<xsl:text>Révison</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>Date non qualifiée</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>	
    
    <xsl:template name="spatialRepresentationTypeCodeFR">
		<xsl:param name="spatialRepresentationTypeCode"/>
		<xsl:choose>
			<xsl:when test="$spatialRepresentationTypeCode = 'vector'">
				<xsl:text>Données vectorielles</xsl:text>
			</xsl:when>
			<xsl:when test="$spatialRepresentationTypeCode = 'grid'">
				<xsl:text>Données raster</xsl:text>
			</xsl:when>
			<xsl:when test="$spatialRepresentationTypeCode = 'tin'">
				<xsl:text>Maillage triangulaire irrégulier</xsl:text>
			</xsl:when>
			<xsl:when test="$spatialRepresentationTypeCode = 'textTable'">
				<xsl:text>Texte ou tableau</xsl:text>
			</xsl:when>
			<xsl:when test="$spatialRepresentationTypeCode = 'stereoModel'">
				<xsl:text>Modèle de terrain</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of disable-output-escaping="yes" select="$spatialRepresentationTypeCode"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>	

	<xsl:template name="RoleCodeTemplateFR">
		<xsl:param name="RoleCode"/>
		<xsl:choose>
			<xsl:when test="$RoleCode = 'pointOfContact'">
				<xsl:text>Point de contact</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'resourceProvider'">
				<xsl:text>Fournisseur</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'custodian'">
				<xsl:text>Administrateur</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'owner'">
				<xsl:text>Propriétaire</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'user'">
				<xsl:text>Utilisateur</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'distributor'">
				<xsl:text>Distributeur</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'originator'">
				<xsl:text>Créateur des données</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'principalInvestigator'">
				<xsl:text>Analyste principal</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'processor'">
				<xsl:text>Responsable du traitement</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'publisher'">
				<xsl:text>Editeur (publication)</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'author'">
				<xsl:text>Auteur</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'editor'">
				<xsl:text>Editeur</xsl:text>
			</xsl:when>
			<xsl:when test="$RoleCode = 'partner'">
				<xsl:text>Partenaire</xsl:text>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text>Inconnue</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<!-- Template CategoryCode -->
	<xsl:template name="categoryCodeTemplateFR">
		<xsl:param name="categoryCode"/>
		<xsl:choose>
			<xsl:when test="$categoryCode = 'farming'">
				<xsl:text>Agriculture</xsl:text>
			</xsl:when>
			<xsl:when test="$categoryCode = 'biota'">
				<xsl:text>Biologie</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'boundaries'">
				<xsl:text>Limites</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'climatologyMeteorologyAtmosphere'">
				<xsl:text>Climatologie/météorologie</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'economy'">
				<xsl:text>Economie</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'elevation'">
				<xsl:text>Altimétrie</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'environment'">
				<xsl:text>Environnement</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'geoscientificinformation'">
				<xsl:text>Sciences de la Terre</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'health'">
				<xsl:text>Santé</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'imageryBaseMapsEarthCover'">
				<xsl:text>Cartes de base, imagerie</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'intelligenceMilitary'">
				<xsl:text>Activités militaires</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'inlandWaters'">
				<xsl:text>Eaux intérieures</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'location'">
				<xsl:text>Localisation</xsl:text>	
			</xsl:when>			
			<xsl:when test="$categoryCode = 'oceans'">
				<xsl:text>Océans</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'planningCadastre'">
				<xsl:text>Cadastre, aménagement</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'society'">
				<xsl:text>Société</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'structure'">
				<xsl:text>Constructions et ouvrages</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'transportation'">
				<xsl:text>Transport</xsl:text>	
			</xsl:when>	
			<xsl:when test="$categoryCode = 'utilitiesCommunication'">
				<xsl:text>Réseau de distribution et d'évacuation</xsl:text>	
			</xsl:when>	
			<xsl:otherwise>
				<xsl:text>Non renseignée</xsl:text>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="createLinkRelationFR">
		<a>
			<xsl:attribute name="title">Informations détailliées sur: <xsl:value-of disable-output-escaping="yes" select="@object_name" />
			</xsl:attribute>
			<xsl:attribute name="class">intern</xsl:attribute>
			<xsl:attribute name="href">index.php?tmpl=index&amp;option=com_easysdi_catalog&amp;Itemid=2&amp;context=geocatalog&amp;toolbar=1&amp;task=showMetadata&amp;type=complete&amp;id=<xsl:value-of select="@metadata_guid" />
			</xsl:attribute>
			<xsl:value-of disable-output-escaping="yes" select="@object_name" />
			<xsl:text>: Informations détailliées</xsl:text>
		</a>
	</xsl:template>

	<!-- string replacement -->
	<xsl:template name="string-replace-all">
		<xsl:param name="text" />
		<xsl:param name="replace" />
		<xsl:param name="by" />
		<xsl:choose>
			<xsl:when test="contains($text, $replace)">
				<xsl:value-of select="substring-before($text,$replace)" />
				<xsl:value-of select="$by" />
				<xsl:call-template name="string-replace-all">
					<xsl:with-param name="text" select="substring-after($text,$replace)" />
					<xsl:with-param name="replace" select="$replace" />
					<xsl:with-param name="by" select="$by" />
				</xsl:call-template>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$text" />
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	<xsl:template name="dateTemplateFR">
		<xsl:param name="datevar" />
		<xsl:choose>
			<xsl:when test="$datevar!=''">
				<xsl:value-of select="date:day-in-month($datevar)"/>
				<xsl:text>/</xsl:text>
				<xsl:value-of select="date:month-in-year($datevar)"/>
				<xsl:text>/</xsl:text>
				<xsl:value-of select="date:year($datevar)"/>
			</xsl:when>
			<xsl:otherwise>
				Non renseigné
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	
	<!-- ADRESSE TEMPLATE FR -->
	<xsl:template name="addressTemplateFR">
	
        <xsl:if test="gmd:CI_ResponsibleParty/gmd:organisationName/gco:CharacterString != ''">
										<xsl:value-of select="gmd:CI_ResponsibleParty/gmd:organisationName/gco:CharacterString" />
									</xsl:if>
									
									<xsl:if test="gmd:CI_ResponsibleParty/gmd:individualName/gco:CharacterString != ''">
									<br />
									<xsl:value-of select="gmd:CI_ResponsibleParty/gmd:individualName/gco:CharacterString" />
									</xsl:if>
									
									<xsl:if test="gmd:CI_ResponsibleParty/gmd:positionName/gco:CharacterString != ''">
									<xsl:text> ( </xsl:text>
									<xsl:value-of select="gmd:CI_ResponsibleParty/gmd:positionName/gco:CharacterString" /><xsl:text> ) </xsl:text>
									</xsl:if>
									
									<xsl:if test="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:deliveryPoint/gco:CharacterString  != ''">
									<br />
									<xsl:value-of select="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:deliveryPoint/gco:CharacterString" />
									</xsl:if>
									
									<xsl:if test="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:postalCode/gco:CharacterString  != ''">
									<br />
									<xsl:value-of select="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:postalCode/gco:CharacterString" />
									</xsl:if>
									
									<xsl:if test="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:city/gco:CharacterString  != ''">
										<xsl:choose> 
											<xsl:when test="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:postalCode/gco:CharacterString  = ''">
												<br />
											</xsl:when>
											<xsl:otherwise>
												<xsl:text> </xsl:text>
											</xsl:otherwise>
										</xsl:choose>
										<xsl:value-of select="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:city/gco:CharacterString" />
									</xsl:if>
									
									<xsl:if test="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:phone/gmd:CI_Telephone/gmd:voice  != ''">
										<br />
										<xsl:for-each select="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:phone/gmd:CI_Telephone/gmd:voice">
											<xsl:value-of select="gco:CharacterString" /><xsl:text>  </xsl:text>
										</xsl:for-each>
									
									</xsl:if>
									                                    
									<xsl:if test="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:electronicMailAddress/gco:CharacterString != ''">
									<br />
										<xsl:element name="a">
											<xsl:attribute name="href"><xsl:value-of select="concat('mailto:',gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:electronicMailAddress/gco:CharacterString)" /></xsl:attribute>
											<xsl:value-of select="gmd:CI_ResponsibleParty/gmd:contactInfo/gmd:CI_Contact/gmd:address/gmd:CI_Address/gmd:electronicMailAddress/gco:CharacterString" />
										</xsl:element> 
									</xsl:if>
									<br />

	</xsl:template>
	
	<xsl:template name="scopeCodeTemplateFR">
		<xsl:param name="scopeCode"/>
		<xsl:choose>
			<xsl:when test="$scopeCode = 'attribute'">
				<xsl:text>Attribut</xsl:text>
			</xsl:when>
			<xsl:when test="$scopeCode = 'attributeType'">
				<xsl:text>Type d'attribut</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'collectionHardware'">
				<xsl:text>collectionHardware</xsl:text>	
			</xsl:when>			
			<xsl:when test="$scopeCode = 'collectionSession'">
				<xsl:text>collectionSession</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'dataset'">
				<xsl:text>dataset</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'series'">
				<xsl:text>series</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'nonGeographicDataset'">
				<xsl:text>nonGeographicDataset</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'dimensionGroup'">
				<xsl:text>dimensionGroup</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'feature'">
				<xsl:text>feature</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'featureType'">
				<xsl:text>featureType</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'propertyType'">
				<xsl:text>propertyType</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'fieldSession'">
				<xsl:text>fieldSession</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'software'">
				<xsl:text>software</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'service'">
				<xsl:text>service</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'model'">
				<xsl:text>model</xsl:text>	
			</xsl:when>	
			<xsl:when test="$scopeCode = 'tile'">
				<xsl:text>tile</xsl:text>	
			</xsl:when>	
			
			<xsl:otherwise>
				<xsl:text/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
    <!-- Template MaintenanceFrequencyCode -->
	<xsl:template name="maintenanceFrequencyCodeTemplate">
		<xsl:param name="maintenanceFrequencyCode"/>
			<xsl:choose>
				<xsl:when test="$maintenanceFrequencyCode = 'continual'">
                    <xsl:text>Continue</xsl:text>	
				</xsl:when>
				<xsl:when test="$maintenanceFrequencyCode = 'daily'">
					<xsl:text>Quotidienne</xsl:text>	
				</xsl:when>		
				<xsl:when test="$maintenanceFrequencyCode = 'weekly'">
					<xsl:text>Hebdomadaire</xsl:text>
				</xsl:when>
				<xsl:when test="$maintenanceFrequencyCode = 'fortnightly'">
					<xsl:text>Bimensuelle</xsl:text>	
				</xsl:when>	
				<xsl:when test="$maintenanceFrequencyCode = 'monthly'">
					<xsl:text>Mensuelle</xsl:text>
				</xsl:when>
				<xsl:when test="$maintenanceFrequencyCode = 'quarterly'">
					<xsl:text>Trimestrielle</xsl:text>	
				</xsl:when>	
				<xsl:when test="$maintenanceFrequencyCode = 'biannually'">
					<xsl:text>Semestrielle</xsl:text>
				</xsl:when>
				<xsl:when test="$maintenanceFrequencyCode = 'annually'">
					<xsl:text>Annuelle</xsl:text>	
				</xsl:when>	
				<xsl:when test="$maintenanceFrequencyCode = 'asNeeded'">
					<xsl:text>Au besoin</xsl:text>
				</xsl:when>
				<xsl:when test="$maintenanceFrequencyCode = 'irregular'">
					<xsl:text>Irrégulière</xsl:text>	
				</xsl:when>	
				<xsl:when test="$maintenanceFrequencyCode = 'notPlanned'">
				<xsl:text>Non planifiée</xsl:text>	
				</xsl:when>
				<xsl:when test="$maintenanceFrequencyCode = 'unknown'">
	      <xsl:text>Inconnue</xsl:text>
				</xsl:when>	
				<xsl:when test="$maintenanceFrequencyCode = 'userDefined'">
					<xsl:text>définie par l'utilisateur</xsl:text>
				</xsl:when>	
				<xsl:otherwise>
					<xsl:value-of disable-output-escaping="yes" select="$maintenanceFrequencyCode"></xsl:value-of>
				</xsl:otherwise>
			</xsl:choose>
	</xsl:template>
    <xsl:template name="nl2br">
        <xsl:param name="chaine"/>
        <xsl:choose>
            <xsl:when test="contains($chaine, '&#10;')">
                <xsl:value-of select="substring-before($chaine, '&#10;')"/>
                <br />
                <xsl:call-template name="nl2br">
                    <xsl:with-param name="chaine" select="substring-after($chaine, '&#10;')"/>
                </xsl:call-template>
            </xsl:when>
            <xsl:otherwise>
                <xsl:value-of select="$chaine"/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:template>


	<xsl:template name="ContactImgResource">
		<xsl:param name="contact"/>
		<xsl:choose>
			<xsl:when test="$contact = 'apem.asso.fr'">
				<xsl:text>media/easysdi/catalog/logo/apem.jpg</xsl:text>
			</xsl:when>

			<xsl:when test="$contact = 'gers.cci.fr'">
				<xsl:text>media/easysdi/catalog/logo/cci32.gif</xsl:text>	
			</xsl:when>	

			<xsl:when test="$contact = 'teleparc.net'">
				<xsl:text>media/easysdi/catalog/logo/cci32.gif</xsl:text>	
			</xsl:when>	

			<xsl:when test="$contact = 'developpement-durable.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>

			<xsl:when test="$contact = 'mnhn.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_mnhn.gif</xsl:text>
			</xsl:when>			

			<xsl:when test="$contact = 'eau-adour-garonne.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_aeag.gif</xsl:text>
			</xsl:when>		
	
			<xsl:when test="$contact = 'brgm.fr'">
				<xsl:text>media/easysdi/catalog/logo/logoBRGM.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'equipement-agriculture.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	
		
			<xsl:when test="$contact = 'ign.fr'">
				<xsl:text>media/easysdi/catalog/logo/logoIGN.gif</xsl:text>
			</xsl:when>

			<xsl:when test="$contact = 'languedoc-roussillon.ecologie.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	
	
			<xsl:when test="$contact = 'equipement.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	
	
			<xsl:when test="$contact = 'midi-pyrenees.ecologie.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	
	
			<xsl:when test="$contact = 'adacl40.fr'">
				<xsl:text>media/easysdi/catalog/logo/CG-landes.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'cemagref.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_cemagref.gif</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'ifn.fr'">
				<xsl:text>media/easysdi/catalog/logo/logoIGN.gif</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'ecologie.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'sandre.eaufrance.fr'">
				<xsl:text>media/easysdi/catalog/logo/logoSandre.png</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'vnf.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_vnf.png</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'onf.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo-ONF.png</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'shom.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_shom.JPG</xsl:text>
			</xsl:when>	


			<xsl:when test="$contact = 'prim.net'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	


			<xsl:when test="$contact = 'crige-paca.org'">
				<xsl:text>media/easysdi/catalog/logo/CRIGEPACA.gif</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'equipement.gouv.gt'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'geofoncier.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_OGE.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'crpf.fr'">
				<xsl:text>media/easysdi/catalog/logo/crpf_logo.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'montpellier-agglo.com'">
				<xsl:text>media/easysdi/catalog/logo/logo_montpellier-agglo.gif</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'agriculture.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'herault.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'diact.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'cuc-cherbourg.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_cuc.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'rff.fr'">
				<xsl:text>media/easysdi/catalog/logo/Logo-RFF.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'dordogne.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'diact.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_etat.jpg</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'dgfip.finances.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/LogoDGFP.png</xsl:text>
			</xsl:when>	
			
			<xsl:when test="$contact = 'inao.gouv.fr'">
				<xsl:text>media/easysdi/catalog/logo/logo_inao.png</xsl:text>
			</xsl:when>	
			
			<xsl:when test="$contact = 'emc3.fr'">
				<xsl:text>http://www.geoclip.fr/img/logo_emc3_2010.png</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'airaq.asso.fr'">
				<xsl:text>media/easysdi/catalog/logo/airaq-logo.png</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'bordeaux-euratlantique.fr'">
				<xsl:text>media/easysdi/catalog/logo/bordeaux-euratlantique-logo.png</xsl:text>
			</xsl:when>	

			<xsl:when test="$contact = 'pierroton.inra.fr'">
				<xsl:text>media/easysdi/catalog/logo/inra-logo.png</xsl:text>
			</xsl:when>
	
			<xsl:when test="$contact = 'vignevin.com'">
				<xsl:text>media/easysdi/catalog/logo/ifv-logo.png</xsl:text>
			</xsl:when>

			<xsl:when test="$contact = 'aquitaine.fr'">
				<xsl:text>media/easysdi/catalog/logo/cr_aquitaine-logo.png</xsl:text>
			</xsl:when>

			<xsl:when test="$contact = 'si17.fr'">
				<xsl:text>media/easysdi/catalog/logo/gpf17-logo.png</xsl:text>
			</xsl:when>

			<xsl:otherwise>
				<xsl:text>media/easysdi/catalog/logo/blank.png</xsl:text>
			</xsl:otherwise>
		</xsl:choose>

	</xsl:template>

</xsl:stylesheet>


