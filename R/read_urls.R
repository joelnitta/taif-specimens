#' Read specimen URLs from file
#'
#' @param filepath Path to the text file containing URLs (one per line)
#'
#' @return Character vector of URLs
read_specimen_urls <- function(filepath) {
  urls <- readLines(filepath)
  # Remove empty lines and whitespace
  urls <- urls[urls != "" & !is.na(urls)]
  urls <- trimws(urls)
  # Filter out empty strings after trimming
  urls <- urls[urls != ""]

  message("Loaded ", length(urls), " URLs from ", filepath)

  return(urls)
}
