<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head><title>Relevé bancaire</title><meta charset="utf-8"/></head>
      <body>
        <h1>Relevé bancaire — <xsl:value-of select="releve/@RIB"/></h1>
        <p><strong>Date relevé :</strong> <xsl:value-of select="releve/dateReleve"/></p>
        <p><strong>Solde :</strong> <xsl:value-of select="releve/solde"/></p>

        <h2>Opérations</h2>
        <table border="1" cellpadding="6" cellspacing="0">
          <tr><th>Type</th><th>Date</th><th>Montant</th><th>Description</th></tr>
          <xsl:for-each select="releve/operations/operation">
            <tr>
              <td><xsl:value-of select="@type"/></td>
              <td><xsl:value-of select="@date"/></td>
              <td><xsl:value-of select="@montant"/></td>
              <td><xsl:value-of select="@description"/></td>
            </tr>
          </xsl:for-each>
        </table>

        <h3>Totaux</h3>
        <p><strong>Total CRÉDIT :</strong> <xsl:value-of select="sum(releve/operations/operation[@type='CREDIT']/@montant)"/></p>
        <p><strong>Total DÉBIT :</strong> <xsl:value-of select="sum(releve/operations/operation[@type='DEBIT']/@montant)"/></p>

      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
