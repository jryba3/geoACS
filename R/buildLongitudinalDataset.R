#' Build Longitudinal ACS Dataset
#'
#' Combines multiple cleaned ACS datasets into a single longitudinal dataset
#' organized by geographic unit and year.
#'
#' @param files A character vector of file paths to cleaned ACS C16001 CSV files.
#' All files must have identical column names and structures in order to be
#' combined into a longitudinal dataset.
#'
#' @param output_name Character string specifying the name and path of the
#' output CSV file to be created.
#'
#' @return Writes a longitudinal master dataset to disk as a CSV file. The
#' dataset contains records from all selected input files combined into a
#' single data frame. An error is returned if the selected files do not have
#' identical column names.
#'
#' @examples
#' \dontshow{
#' files <- c(
#' system.file("extdata","ACSDT5Y2021.C16001-Data_clean.csv",
#' package = "geoACS"),
#' system.file("extdata","ACSDT5Y2022.C16001-Data_clean.csv",
#' package = "geoACS"),
#' system.file("extdata","ACSDT5Y2023.C16001-Data_clean.csv",
#' package = "geoACS"))
#' }
#' build_longitudinal_dataset(
#'   files,
#'   output_name = "language_master.csv"
#' )
#'
#' @export
build_longitudinal_dataset <- function(files, output_name) {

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

  class(master) <- c(
    "geoacs_longitudinal",
    class(master)
  )

  write.csv(
    master,
    output_name,
    row.names = FALSE
  )

  return(master)
}
