# Aynaghor Locations Interactive Map Generator
# Enhanced version with configuration management and error handling

# Load required libraries
suppressPackageStartupMessages({
  library(leaflet)
  library(htmlwidgets)
  library(yaml)
})

# Configuration and utility functions
load_config <- function(config_path = "config/config.yml") {
  if (!file.exists(config_path)) {
    stop("Configuration file not found: ", config_path)
  }
  
  tryCatch({
    config <- yaml.load_file(config_path)
    return(config)
  }, error = function(e) {
    stop("Error loading configuration: ", e$message)
  })
}

validate_data <- function(data, required_columns) {
  missing_cols <- setdiff(required_columns, names(data))
  if (length(missing_cols) > 0) {
    stop("Missing required columns: ", paste(missing_cols, collapse = ", "))
  }
  
  # Check for missing coordinates
  invalid_rows <- which(is.na(data$Latitude) | is.na(data$Longitude))
  if (length(invalid_rows) > 0) {
    warning("Found ", length(invalid_rows), " rows with missing coordinates. These will be excluded.")
    data <- data[-invalid_rows, ]
  }
  
  return(data)
}

fetch_data <- function(url, required_columns, validate = TRUE) {
  cat("Fetching data from:", url, "\n")
  
  tryCatch({
    data <- read.csv(url, stringsAsFactors = FALSE)
    cat("Successfully loaded", nrow(data), "rows\n")
    
    if (validate) {
      data <- validate_data(data, required_columns)
      cat("Data validation completed. Final dataset:", nrow(data), "rows\n")
    }
    
    return(data)
  }, error = function(e) {
    stop("Error fetching data: ", e$message)
  })
}

create_map <- function(data, config) {
  map_config <- config$map
  
  # Create base map
  m <- leaflet(data) %>%
    addTiles() %>%
    setView(
      lng = map_config$center$longitude,
      lat = map_config$center$latitude,
      zoom = map_config$center$zoom
    )
  
  # Add markers
  m <- m %>%
    addCircleMarkers(
      lng = ~Longitude,
      lat = ~Latitude,
      radius = map_config$markers$radius,
      color = map_config$markers$color,
      stroke = map_config$markers$stroke,
      fillOpacity = map_config$markers$fillOpacity,
      popup = ~paste(
        "<b>Location:</b>", Location, "<br>",
        "<b>Note:</b>", Note
      ),
      label = ~Location
    )
  
  return(m)
}

# Main execution
main <- function() {
  cat("=== Aynaghor Locations Map Generator ===\n")
  
  # Load configuration
  config <- load_config()
  
  # Fetch and validate data
  data <- fetch_data(
    url = config$data$sheet_url,
    required_columns = config$data$required_columns,
    validate = config$development$validate_data
  )
  
  # Create map
  cat("Creating interactive map...\n")
  map <- create_map(data, config)
  
  # Save map
  output_file <- config$output$filename
  cat("Saving map to:", output_file, "\n")
  
  saveWidget(
    map, 
    file = output_file,
    title = config$output$title
  )
  
  cat("Map generation completed successfully!\n")
  cat("Open", output_file, "in your browser to view the map.\n")
  
  return(map)
}

# Execute main function
if (!interactive()) {
  main()
} else {
  # For interactive use, just run main and display the map
  map_result <- main()
  map_result
}