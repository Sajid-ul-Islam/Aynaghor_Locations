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
 
