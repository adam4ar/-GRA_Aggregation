# Clear variables from the global environment to help prevent artifact bugs
rm(list = ls())


# Allow the workflow to start with empty or missing output folders.
dir.create("./3_incremental", showWarnings = FALSE)
dir.create("./4_product", showWarnings = FALSE)


# Render the metadata rmarkdown file to an HTML formatted readme report
#   in the product pipeline folder.
# Specify that the working directory for any R code in the Rmarkdown file
#   should the current working directory rather than the location of the
#   Rmd file.
# An html_document object is passed to the output_format argument to configure
#   rmarkdown to create a floating table of contents in the rendered report
rmarkdown::render(
  input = "./2_protocol/2_metadata.Rmd",
  output_format = rmarkdown::html_document(
    toc = TRUE,
    toc_depth = 3,
    toc_float = list(
      collapsed = TRUE,
      print = FALSE
    ),
    theme = "simplex"
  ),
  output_dir = "./4_product",
  output_file = "readme.html",
  knit_root_dir = getwd()
)

