# Load packages
library(targets)
library(tarchetypes)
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
source("R/write_output.R")

# Define the targets workflow
list(
  # Read URLs from file
  tar_file_read(
    specimen_urls,
    "urls.txt",
    read_specimen_urls(!!.x),
    description = "Load specimen URLs from urls.txt"
  ),

  # Scrape specimen data
  tar_target(
    specimen_data,
    scrape_specimens(specimen_urls),
    description = "Scrape specimen data from all URLs"
  ),

  # Write results to spreadsheet
  tar_file(
    output_file,
    write_specimen_csv(specimen_data),
    description = "Write specimen data to CSV spreadsheet"
  )
)
