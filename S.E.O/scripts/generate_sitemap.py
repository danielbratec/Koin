#!/usr/bin/env python3
# Gera sitemap.xml a partir de uma lista de páginas (exemplo simples)

from datetime import date
import xml.etree.ElementTree as ET

BASE_URL = "https://www.bratec.corporation.com"
pages = [
    ("/", "daily", "1.0"),
    ("/sobre", "monthly", "0.8"),
    ("/blog/exemplo-post", "weekly", "0.7"),
]

urlset = ET.Element("urlset", {
    "xmlns": "http://www.sitemaps.org/schemas/sitemap/0.9",
    "xmlns:xhtml": "http://www.w3.org/1999/xhtml"
})

for path, changefreq, priority in pages:
    url = ET.SubElement(urlset, "url")
    ET.SubElement(url, "loc").text = BASE_URL + path
    ET.SubElement(url, "lastmod").text = date.today().isoformat()
    ET.SubElement(url, "changefreq").text = changefreq
    ET.SubElement(url, "priority").text = priority

tree = ET.ElementTree(urlset)
tree.write("sitemap.xml", encoding="utf-8", xml_declaration=True)
print("sitemap.xml gerado.")
