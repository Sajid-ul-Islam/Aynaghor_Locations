# Setup Guide

## Prerequisites

Before running this project, ensure you have the following installed:

### R Environment
- **R** (version 4.0 or higher)
- **RStudio** (recommended for development)

### Required R Packages
Install the following packages in R:

```r
# Core packages
install.packages(c(
  "leaflet",      # Interactive maps
  "htmlwidgets",  # HTML widget framework
  "yaml"          # Configuration file parsing
))
```

## Installation Steps

1. **Clone the repository**:
   ```bash
   git clone <your-repository-url>
   cd Aynaghor_Locations
   ```

2. **Verify project structure**:
   ```
   Aynaghor_Locations/
   ├── src/
   ├── config/
   ├── docs/
   ├── assets/
   └── README.md
   ```

3. **Install R dependencies**:
   ```r
   # Run in R console
   source("install_packages.r")  # If available
   # OR manually:
   install.packages(c("leaflet", "htmlwidgets", "yaml"))
   ```

## Running the Application

### Method 1: Command Line
```bash
cd Aynaghor_Locations
Rscript src/Aynaghor_Locations.r
```

### Method 2: RStudio
1. Open RStudio
2. Set working directory: `setwd("path/to/Aynaghor_Locations")`
3. Run: `source("src/Aynaghor_Locations.r")`

### Method 3: Interactive R Session
```r
# Set working directory
setwd("path/to/Aynaghor_Locations")

# Load and run the script
source("src/Aynaghor_Locations.r")
```

## Configuration

The application uses `config/config.yml` for settings:

- **Data source**: Google Sheets CSV URL
- **Map settings**: Center coordinates, zoom level
- **Marker styling**: Colors, size, opacity
- **Output options**: Filename, title

To modify settings, edit `config/config.yml` before running the script.

## Troubleshooting

### Common Issues

1. **Package not found**:
   ```r
   install.packages("package_name")
   ```

2. **Configuration file not found**:
   - Ensure you're in the project root directory
   - Check that `config/config.yml` exists

3. **Data fetch errors**:
   - Verify internet connection
   - Check Google Sheets URL is accessible
   - Ensure CSV format is correct

4. **Permission errors**:
   - Check write permissions in project directory
   - Run R/RStudio as administrator if needed

### Getting Help

- Check the main [README.md](../README.md)
- Review error messages carefully
- Ensure all prerequisites are met
- Verify file paths and working directory
