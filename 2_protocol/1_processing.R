# Clear variables from the global environment before processing.
rm(list = ls())

# Allow the workflow to start with empty or missing output folders.
dir.create("./3_incremental", showWarnings = FALSE)
dir.create("./4_product", showWarnings = FALSE)

# Render the processing notes in the incremental pipeline folder.
rmarkdown::render(
  input = "./2_protocol/1_processing.Rmd",
  output_format = "html_document",
  output_dir = "./3_incremental",
  output_file = "processing_notes.html",
  knit_root_dir = getwd()
)
