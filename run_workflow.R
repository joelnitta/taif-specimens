#!/usr/bin/env Rscript

# Run the TAIF specimen data extraction workflow

library(targets)

message("Running TAIF specimen extraction workflow...")
message("")

# Check if urls.txt exists
if (!file.exists("urls.txt")) {
  stop(
    "urls.txt not found in current directory. ",
    "Please ensure urls.txt is in the project directory."
  )
}

# Run the targets pipeline
tar_make()

message("")
message("Workflow complete!")
message("Results are saved in: taif_specimens.csv")
