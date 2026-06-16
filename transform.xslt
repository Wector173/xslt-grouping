<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" indent="yes" encoding="utf-8" />

  <!-- Ключ для группировки по городу и названию организации -->
  <xsl:key name="group-by-city-org" match="item" use="concat(@city, '|', @org)" />

  <xsl:template match="/orgs">
    <html>
      <head>
        <title>Группировка товаров по компаниям</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 20px; }
          table { border-collapse: collapse; width: 100%; }
          th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
          th { background-color: #f2f2f2; }
          h2 { margin-top: 30px; }
        </style>
      </head>
      <body>
        <h1>Товары по компаниям (с учётом города)</h1>
        <!-- Выбираем только первый элемент каждой группы -->
        <xsl:for-each select="item[generate-id() = generate-id(key('group-by-city-org', concat(@city, '|', @org))[1])]">
          <!-- Сортируем по городу и названию для удобства -->
          <xsl:sort select="@city" />
          <xsl:sort select="@org" />
          <xsl:variable name="city" select="@city" />
          <xsl:variable name="org" select="@org" />
          <h2>
            <xsl:value-of select="$city" /> – <xsl:value-of select="$org" />
          </h2>
          <table>
            <tr>
              <th>Товар</th>
              <th>Цена</th>
            </tr>
            <!-- Для текущей группы выбираем все товары -->
            <xsl:for-each select="key('group-by-city-org', concat($city, '|', $org))">
              <tr>
                <td><xsl:value-of select="@title" /></td>
                <td><xsl:value-of select="@value" /></td>
              </tr>
            </xsl:for-each>
          </table>
        </xsl:for-each>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
