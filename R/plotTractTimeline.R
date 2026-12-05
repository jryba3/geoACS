#' Plot a Tract Timeline
#'
#' Creates a line plot showing changes in a selected variable over time for
#' a specific census tract.
#'
#' @param cleaned_data A data frame containing longitudinal ACS language data. The
#' data frame must include the variables `geoid`, `year`, and the language
#' variable specified in `language`.
#'
#' @param language Character string giving the name of the language-related
#' variable to plot. The variable must exist as a column in `data`.
#'
#' @param target_geoid Character string containing the GEOID of the census
#' tract to visualize.
#'
#' @return A ggplot2 object showing changes in the selected language variable
#' over time for the specified census tract.
#'
#' @examples
#' plot_tract_timeline(
#'   cleaned_data =  read.csv(system.file("extdata", "tract_master.csv",
#'   package = "geoACS")),
#'   language = "french_haitian_or_cajun",
#'   target_geoid = "11001003302"
#' )
#'
#' @export
plot_tract_timeline <- function(cleaned_data, language, target_geoid) {
  plot_data <- cleaned_data |>
    dplyr::filter(
      geoid == target_geoid
    ) |>
    dplyr::select(
      year,
      value = dplyr::all_of(language)
    ) |>
    dplyr::arrange(as.numeric(year))

  ggplot2::ggplot(
    plot_data,
    ggplot2::aes(
      x = as.numeric(year),
      y = as.numeric(value)
    )
  ) +
    ggplot2::geom_line(
      color = "#0072B2",
      linewidth = 1.2
    ) +
    ggplot2::geom_point(
      color = "#0072B2",
      size = 3
    ) +
    ggplot2::scale_x_continuous(
      breaks = sort(unique(as.numeric(plot_data$year)))
    ) +
    ggplot2::theme_minimal(
      base_size = 12
    ) +
    ggplot2::theme(
      plot.title = ggplot2::element_text(
        face = "bold",
        size = 14),
      panel.grid.minor = ggplot2::element_blank(),
      axis.title = ggplot2::element_text(face = "bold")
    ) +
    ggplot2::labs(
      title = paste(
        language |>
          stringr::str_replace_all("_"," ")|>
          stringr::str_to_title(),
        "Over Time In GEOID:",
        target_geoid
      ),
      x = "Year",
      y = language |>
        stringr::str_replace_all("_"," ")|>
        stringr::str_to_title()
    )
}
