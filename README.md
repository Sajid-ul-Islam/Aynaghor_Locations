# Aynaghor Locations

**Interactive map documenting secret detention and torture facilities across Bangladesh.**

[**View Live Map**](https://saajiidi.github.io/Aynaghor_Locations/)

## What is Aynaghor?

"Aynaghor" (আয়নাঘর — "House of Mirrors") refers to secret detention facilities operated by Bangladeshi security forces — including **DGFI, RAB, CTTC, DB, and ATU** — where individuals were held without legal process, subjected to enforced disappearances, interrogation, and torture.

## Features

- **Interactive Map** — Leaflet.js-powered map with marker clustering, dark theme, and smooth animations
- **21+ Documented Locations** — Across 8 divisions, covering 5 agencies
- **Search & Filter** — Filter by agency, search by location name or notes
- **Live Data** — Fetches data from a public Google Sheet (with offline fallback)
- **Responsive Design** — Works on desktop, tablet, and mobile
- **SEO Optimized** — Semantic HTML, Open Graph, Twitter Cards, JSON-LD structured data, sitemap

## Data Source

Location data is sourced from a [public Google Sheet](https://docs.google.com/spreadsheets/d/e/2PACX-1vQyW2GaApIo_jB4Kbh5jv5aPuN-eIlb3P__-EC6bUHQvGf7siqPh04JfxfNYNFCg3VHwDUO1DSry4HT/pub?output=csv) compiled from reports, survivor testimony, and investigative journalism.

## Tech Stack

- **Leaflet.js** — Interactive mapping
- **Leaflet.markercluster** — Marker clustering
- **Vanilla JS** — No framework dependencies
- **CSS Custom Properties** — Themeable dark UI
- **Google Sheets CSV** — Live data source

## Development

This is a single-page static site. To run locally:

```bash
# Any static server works
npx serve .
# or
python -m http.server 8000
```

The original R script (`Aynaghor_Locations.r`) was used for the initial prototype. The current version is a complete rewrite in HTML/CSS/JS for better UX, performance, and SEO.

## License

Open source. Data is compiled from publicly available sources.
