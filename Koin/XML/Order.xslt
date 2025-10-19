<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template match="/Order">
    {
    "orderId":"<xsl:value-of select="OrderId"/>",
    "merchantId":"<xsl:value-of select="MerchantId"/>",
    "amount": {
      "currency":"<xsl:value-of select="Amount/Currency"/>",
      "total":<xsl:value-of select="Amount/Total"/>
    },
    "buyer": {
      "name":"<xsl:value-of select="Buyer/Name"/>",
      "email":"<xsl:value-of select="Buyer/Email"/>",
      "document":"<xsl:value-of select="Buyer/Document"/>"
    },
    "items": [
      <xsl:for-each select="Items/Item">
        {
          "sku":"<xsl:value-of select="SKU"/>",
          "name":"<xsl:value-of select="Name"/>",
          "quantity":<xsl:value-of select="Quantity"/>,
          "unitPrice":<xsl:value-of select="UnitPrice"/>
        }<xsl:if test="position()!=last()">,</xsl:if>
      </xsl:for-each>
    ]
    }
  </xsl:template>
</xsl:stylesheet>
