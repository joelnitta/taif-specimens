#' Extract field value between two labels
#'
#' Finds the position of current_label, then extracts text until next_label.
#'
#' @param text Full page text
#' @param current_label Current field label to find
#' @param next_label Next field label (to know where to stop)
#'
#' @return Character value or NA
extract_between_labels <- function(text, current_label, next_label) {
  # Find the positions of the labels
  current_pos <- stringr::str_locate(text, current_label)
  next_pos <- stringr::str_locate(text, next_label)

  # If either label is missing, return NA
  if (anyNA(current_pos) || anyNA(next_pos)) {
    return(NA_character_)
  }

  # Extract text between start of current_label and start of next_label
  start <- current_pos[1, 2] + 1 # After the label ends
  end <- next_pos[1, 1] - 1 # Before the next label starts

  if (end <= start) {
    return(NA_character_)
  }

  value <- stringr::str_sub(text, start, end)
  stringr::str_trim(value)
}

#' Scrape a single TAIF specimen page
#'
#' @param url Character string of the specimen URL
#'
#' @return Data frame with one row containing specimen information
#'
#' @import rvest
#' @import stringr
scrape_specimen <- function(url) {
  tryCatch(
    {
      # Read the HTML page
      page <- rvest::read_html(url)

      # Extract all text content from the page
      page_text <- page |> rvest::html_text()

      # Extract each field by looking for label followed by next label
      specimen_data <- list(
        Herbarium.no = extract_between_labels(
          page_text,
          "Herbarium no\\.",
          "Family"
        ),
        Family = extract_between_labels(
          page_text,
          "Family",
          "Scientific Name"
        ),
        Scientific.Name = extract_between_labels(
          page_text,
          "Scientific Name",
          "Collector\\(s\\)"
        ),
        Collector = extract_between_labels(
          page_text,
          "Collector\\(s\\)",
          "Coll\\. no\\."
        ),
        Coll.no = extract_between_labels(
          page_text,
          "Coll\\. no\\.",
          "Collecting Date"
        ),
        Collecting.Date = extract_between_labels(
          page_text,
          "Collecting Date",
          "Determined by"
        ),
        Determined.by = extract_between_labels(
          page_text,
          "Determined by",
          "Locality"
        ),
        Locality = extract_between_labels(
          page_text,
          "Locality",
          "Note"
        ),
        Note = extract_between_labels(
          page_text,
          "Note",
          "Herbarium of Taiwan"
        ),
        URL = url
      )

      # Convert to data frame
      as.data.frame(specimen_data, stringsAsFactors = FALSE)
    },
    error = function(e) {
      # Return a row with NA values if scraping fails
      data.frame(
        Herbarium.no = NA_character_,
        Family = NA_character_,
        Scientific.Name = NA_character_,
        Collector = NA_character_,
        Coll.no = NA_character_,
        Collecting.Date = NA_character_,
        Determined.by = NA_character_,
        Locality = NA_character_,
        Note = NA_character_,
        URL = url,
        Error = as.character(e),
        stringsAsFactors = FALSE
      )
    }
  )
}

#' Scrape multiple TAIF specimens
#'
#' @param urls Character vector of specimen URLs
#'
#' @return Data frame with specimen information
#'
#' @import dplyr
#' @import purrr
scrape_specimens <- function(urls) {
  message("Scraping ", length(urls), " specimens...")

  results <-
    urls |>
    unique() |>
    purrr::map_df(scrape_specimen)

  message("Scraping complete. Retrieved ", nrow(results), " records.")

  results
}
