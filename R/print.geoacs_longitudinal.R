print.geoacs_longitudinal <- function(x, ...) {

  cat("geoACS Longitudinal Dataset\n")
  cat("--------------------------\n")
  cat("GeoIDs:", length(unique(x$geoid)), "\n")
  cat("Years:", length(unique(x$year)), "\n")

  invisible(x)
}
