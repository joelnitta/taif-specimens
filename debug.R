library(rvest)

# Test on one URL
url <- "https://taif.tfri.gov.tw/search/specimen.php?SpcmID=454581&DupID=1&SeriID=1&DetID=635893&l=Eng"

page <- read_html(url)
page_text <- html_text(page)

# Find where the specimen data starts and what it looks like
# Look for the section with Herbarium
start_idx <- stringr::str_locate(page_text, "Herbarium")[1]
end_idx <- stringr::str_locate(page_text, "Herbarium of Taiwan")[1]

if (!is.na(start_idx) && !is.na(end_idx)) {
  specimen_section <- stringr::str_sub(page_text, start_idx, end_idx - 1)
  cat("Specimen section:\n")
  cat(specimen_section)
  cat("\n\n---\n\n")
}

# Let's also check what the raw text looks like
cat("First 5000 chars of page:\n")
cat(stringr::str_sub(page_text, 1, 5000))
