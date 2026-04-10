<<<<<<< HEAD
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
=======
# Aynaghor Locations Interactive Map

An interactive web-based map application that visualizes location data using R and Leaflet. This project creates an interactive map showing various locations with detailed information displayed through popups and markers.

## 🗺️ Overview

This application reads location data from a Google Sheets CSV file and generates an interactive map using the Leaflet library. The map is centered on Bangladesh and displays location markers with detailed information accessible through popups.

## 📁 Project Structure

```
Aynaghor_Locations/
├── src/                    # Source code
│   └── Aynaghor_Locations.r
├── config/                 # Configuration files
├── docs/                   # Documentation
├── assets/                 # Static assets and dependencies
│   └── index_files/        # Web dependencies (CSS, JS)
├── index.html             # Generated map output
└── README.md              # This file
```

## 🚀 Quick Start

### Prerequisites

- R (version 4.0 or higher)
- Required R packages:
  - `leaflet`
  - `htmlwidgets`

### Installation

1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd Aynaghor_Locations
   ```

2. Install required R packages:
   ```r
   install.packages(c("leaflet", "htmlwidgets"))
   ```

3. Run the main script:
   ```r
   source("src/Aynaghor_Locations.r")
   ```

4. Open `index.html` in your web browser to view the interactive map.

## 📊 Data Source

The application reads data from a published Google Sheets CSV file containing:
- **Location**: Name of the location
- **Latitude**: Geographic latitude coordinate
- **Longitude**: Geographic longitude coordinate  
- **Note**: Additional information about the location

## 🎯 Features

- **Interactive Map**: Pan, zoom, and explore locations
- **Custom Markers**: Red circle markers for easy identification
- **Popup Information**: Click markers to view detailed location information
- **Responsive Design**: Works on desktop and mobile devices
- **Bangladesh Focus**: Map centered on Bangladesh with appropriate zoom level

## 🛠️ Development

### Modifying the Map

To customize the map appearance or behavior, edit `src/Aynaghor_Locations.r`:

- **Change map center**: Modify `setView()` parameters
- **Update marker style**: Adjust `addCircleMarkers()` options
- **Modify popup content**: Edit the `popup` parameter

### Data Updates

The data source is automatically fetched from Google Sheets. To use different data:

1. Update the `sheet_url` variable in the R script
2. Ensure your CSV has the required columns: Location, Latitude, Longitude, Note

## 📝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test the map generation
5. Submit a pull request

## 📄 License

This project is open source. Please check the repository for license details.

## 🤝 Support

For questions or issues, please open an issue in the repository or contact the maintainers.
 
>>>>>>> aa26a6610ca14df5f6f2bbe9e64a8162970a2a4c
