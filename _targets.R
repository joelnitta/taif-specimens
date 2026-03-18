# Load packages
library(targets)
library(rvest)
library(dplyr)
library(purrr)
library(readr)
library(stringr)

# Set target options
tar_option_set(
  packages = c("rvest", "dplyr", "purrr", "readr", "stringr"),
  memory = "transient",
  garbage_collection = TRUE
)

# Source helper functions
source("R/scrape_specimen.R")
source("R/read_urls.R")

# Define the targets workflow
list(
  # Read URLs from file
  tar_target(
    specimen_urls,
    read_specimen_urls("urls.txt"),
    description = "Load specimen URLs from urls.txt"
  ),

  # Scrape specimen data
  tar_target(
    specimen_data,
    scrape_specimens(specimen_urls),
    description = "Scrape specimen data from all URLs"
  ),

  # Write results to spreadsheet
  tar_target(
    output_file,
    {
      output_path <- "taif_specimens.csv"
      readr::write_csv(specimen_data, output_path)
      message("Results written to ", output_path)
      output_path
    },
    description = "Write specimen data to CSV spreadsheet"
  )
)
