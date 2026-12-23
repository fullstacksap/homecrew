<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0" expand-text="yes"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:wo="urn:seri-indah:workorders"
    exclude-result-prefixes="#all">

  <xsl:output method="xml" indent="yes"/>

  <!-- Their word for the work, our service. -->
  <xsl:variable name="services" as="map(xs:string, xs:string)" select="map {
      'HVAC'    : 'SVC-AC-CLEAN',
      'PLUMB'   : 'SVC-PLUMB-CALLOUT',
      'CLEANING': 'SVC-CLEAN-OFFICE'
    }"/>

  <xsl:template match="/">
    <Bookings>
      <xsl:apply-templates select="wo:WorkOrders/wo:WorkOrder"/>
    </Bookings>
  </xsl:template>

  <xsl:template match="wo:WorkOrder">
    <xsl:variable name="service" select="$services(string(wo:Category))"/>
    <xsl:if test="empty($service)">
      <xsl:message terminate="yes">Unknown category '{wo:Category}' in {@no}</xsl:message>
    </xsl:if>

    <Booking externalId="{@no}">
      <customer_ID>C1003</customer_ID>
      <service_ID><xsl:value-of select="$service"/></service_ID>
      <address><xsl:value-of select="normalize-space(wo:Site)"/></address>
      <preferredDate>
        <!-- 15/01/2027 becomes 2027-01-15 -->
        <xsl:value-of select="replace(wo:WantedOn, '(\d\d)/(\d\d)/(\d{4})', '$3-$2-$1')"/>
      </preferredDate>
      <xsl:if test="wo:Remark">
        <problem><xsl:value-of select="wo:Remark"/></problem>
      </xsl:if>
    </Booking>
  </xsl:template>
</xsl:stylesheet>
