import Head from 'next/head';
import PropTypes from 'prop-types';

export default function SEO({ title, description, url, image, twitterHandle }) {
  const siteName = 'Nome do Site';
  const canonical = url;

  return (
    <Head>
      <title>{title} — {siteName}</title>
      <meta name="description" content={description} />
      <link rel="canonical" href={canonical} />
      <meta property="og:title" content={title} />
      <meta property="og:description" content={description} />
      <meta property="og:url" content={canonical} />
      <meta property="og:site_name" content={siteName} />
      {image && <meta property="og:image" content={image} />}
      <meta name="twitter:card" content="summary_large_image" />
      {twitterHandle && <meta name="twitter:creator" content={twitterHandle} />}
      {/* JSON-LD exemplo mínimo */}
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{
          __html: JSON.stringify({
            "@context": "https://schema.org",
            "@type": "WebPage",
            "url": canonical,
            "name": title,
            "description": description
          })
        }}
      />
    </Head>
  );
}

SEO.propTypes = {
  title: PropTypes.string.isRequired,
  description: PropTypes.string.isRequired,
  url: PropTypes.string.isRequired,
  image: PropTypes.string,
  twitterHandle: PropTypes.string
};
