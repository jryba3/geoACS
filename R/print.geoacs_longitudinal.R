#'Print a geoACS longitudinal dataset
#'
#'Displays basic information about a geoACS longitudinal dataset object.
#'
#'@param x A geoacs_longitudinal object.
#'@param ... Additional arguments passed to methods.
#'
#'@return The object, invisibly.
#'
#'@export
print.geoacs_longitudinal <- function(x, ...) {

  cat("geoACS Longitudinal Dataset\n")
  cat("--------------------------\n")
  cat("GeoIDs:", length(unique(x$geoid)), "\n")
  cat("Years:", length(unique(x$year)), "\n")

  invisible(x)
}
