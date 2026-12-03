#' Build Longitudinal ACS Dataset
#'
#' Combines multiple cleaned ACS datasets into a single longitudinal dataset
#' organized by geographic unit and year.
build_longitudinal_dataset <- function(output_name) {

  files <- tcltk::tk_choose.files(
    multi = TRUE
  )

  datasets <- lapply(
    files,
    function(x) read.csv(
      x,
      stringsAsFactors = FALSE,
      check.names = FALSE,
      colClasses = "character"
    )
  )

  column_names <- lapply(datasets, names)

  same_columns <- all(
    vapply(
      column_names[-1],
      identical,
      logical(1),
      column_names[[1]]
    )
  )

  if (!same_columns) {
    stop(
      "The cleaned files do not have identical column names."
    )
  }

  master <- dplyr::bind_rows(datasets)

  write.csv(
    master,
    output_name,
    row.names = FALSE
  )
}
