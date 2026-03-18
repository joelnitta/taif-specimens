#' Write TAIF specimen data to CSV
#'
#' @param specimen_data Data frame with specimen records
#' @param output_path Output CSV file path
#'
#' @return Character path to written CSV file
write_specimen_csv <- function(
  specimen_data,
  output_path = "taif_specimens.csv"
) {
  readr::write_csv(specimen_data, output_path)
  message("Results written to ", output_path)
  output_path
}
