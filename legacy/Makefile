# Aynaghor Locations Makefile
# Simple automation for common tasks

.PHONY: help install run clean test check-deps

# Default target
help:
	@echo "Available commands:"
	@echo "  install     - Install R dependencies"
	@echo "  run         - Generate the interactive map"
	@echo "  clean       - Remove generated files"
	@echo "  check-deps  - Check if required packages are installed"
	@echo "  test        - Run basic validation tests"

# Install R dependencies
install:
	@echo "Installing R dependencies..."
	Rscript -e "install.packages(c('leaflet', 'htmlwidgets', 'yaml'), repos='https://cran.rstudio.com/')"

# Generate the map
run:
	@echo "Generating interactive map..."
	Rscript src/Aynaghor_Locations.r

# Clean generated files
clean:
	@echo "Cleaning generated files..."
	@if exist index.html del index.html
	@if exist *.html del *.html

# Check if dependencies are installed
check-deps:
	@echo "Checking R dependencies..."
	Rscript -e "required <- c('leaflet', 'htmlwidgets', 'yaml'); installed <- installed.packages()[,1]; missing <- setdiff(required, installed); if(length(missing) > 0) { cat('Missing packages:', paste(missing, collapse=', '), '\n'); quit(status=1) } else { cat('All dependencies installed\n') }"

# Basic validation
test: check-deps
	@echo "Running validation tests..."
	@if not exist config\config.yml echo "ERROR: config/config.yml not found" && exit 1
	@if not exist src\Aynaghor_Locations.r echo "ERROR: src/Aynaghor_Locations.r not found" && exit 1
	@echo "Basic validation passed"
