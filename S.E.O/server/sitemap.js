// Rota Express que serve sitemap dinâmico
const express = require('express');
const router = express.Router();

const BASE = 'https://www.bratec.corporation.com';
const pages = [
  { loc: '/', changefreq: 'daily', priority: 1.0 },
  { loc: '/sobre', changefreq: 'monthly', priority: 0.8 },
  // carregar dinamicamente do DB para sites grandes
];

router.get('/sitemap.xml', (req, res) => {
  res.header('Content-Type', 'application/xml');
  let xml = '<?xml version="1.0" encoding="UTF-8"?>\n';
  xml += '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n';

  pages.forEach(p => {
    xml += '  <url>\n';
    xml += `    <loc>${BASE}${p.loc}</loc>\n`;
    xml += `    <lastmod>${new Date().toISOString().split('T')[0]}</lastmod>\n`;
    xml += `    <changefreq>${p.changefreq}</changefreq>\n`;
    xml += `    <priority>${p.priority}</priority>\n`;
    xml += '  </url>\n';
  });

  xml += '</urlset>';
  res.send(xml);
});

module.exports = router;
