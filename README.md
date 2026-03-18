# TAIF Specimen Data Extraction

An R workflow using [{targets}](https://docs.ropensci.org/targets/) to
download specimen data from the Taiwan Herbarium (TAIF) website.

## Setup

### Requirements

- R 4.0+
- R packages: `targets`, `rvest`, `dplyr`, `purrr`, `readr`

### Installation

Install required packages:

```r
install.packages(c("targets", "rvest", "dplyr", "purrr", "readr"))
```

## Usage

### 1. Add URLs to `urls.txt`

Place specimen URLs in `urls.txt` (one URL per line). URLs should follow
the TAIF specimen page format:

```
https://taif.tfri.gov.tw/search/specimen.php?SpcmID=359980&DupID=1&SeriID=1&DetID=495482&l=Eng
```

### 2. Run the workflow

From the R console:

```r
targets::tar_make()
```

### 3. Review results

The output file `taif_specimens.csv` will contain the extracted data with
the following columns:

- `Herbarium.no` - Herbarium number
- `Family` - Plant family name
- `Scientific.Name` - Scientific name of the specimen
- `Collector` - Primary collector name
- `Coll.no` - Collection number
- `Collecting.Date` - Date when specimen was collected
- `Determined.by` - Who determined the identification
- `Locality` - Collection locality with geographic details
- `Note` - Additional notes
- `URL` - Source URL

## Workflow Details

The workflow is defined in `_targets.R` and consists of three steps:

1. **specimen_urls**: Reads specimen URLs from `urls.txt`
2. **specimen_data**: Scrapes specimen data from each URL
3. **output_file**: Writes the collected data to `taif_specimens.csv`

### Monitoring Progress

View the current state of the workflow:

```r
targets::tar_visnetwork()
```

View detailed runtime information:

```r
targets::tar_meta()
```

## Error Handling

If scraping fails for a particular URL, that row will contain `NA` values
for most fields and an `Error` column with the error message. Review the
`Error` column in the output to identify problematic URLs.

## Notes

- The scraper uses Sys.sleep() implicitly (via targets' memory management)
  to be respectful of the TAIF server
- Large batches of URLs may take considerable time due to network
  requests. Not intended for downloading large amounts of data.

## License

This project is licensed under the MIT License. See
[LICENSE](LICENSE) for details.
