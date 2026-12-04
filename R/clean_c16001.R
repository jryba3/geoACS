#' Clean ACS Data File
#'
#' Imports and standardizes an American Community Survey (ACS) data file
#' exported from the U.S. Census Bureau. The function removes unnecessary
#' metadata columns, standardizes geographic identifiers, preserves leading
#' zeros in FIPS codes, and prepares the dataset for longitudinal analysis.
#'
#' @param langdata Character string giving the path to an ACS C16001 CSV file.
#' The file should be downloaded from the U.S. Census Bureau and include the
#' standard ACS table structure.
#'
#' @param year Numeric or character value identifying the survey year to be
#' added to the output dataset.
#'
#' @return Writes a cleaned CSV file to disk with "_clean" appended to the
#' original file name. The cleaned dataset includes standardized variable
#' names, geographic identifiers (GEOID and FIPS codes), geography level
#' classifications, and the supplied survey year.
#'
#' @examples
#' clean_c16001(
#'   langdata = "ACSDT5Y2023.C16001-Data.csv",
#'   year = 2023
#' )
#' clean_c16001(
#'   langdata = file.choose(),
#'   year = 2023
#' )
#'
#' @export
clean_c16001 <- function(langdata, year) {

  df <- read.csv(
    langdata,
    skip=1,
    #for files with two header rows
    stringsAsFactors = FALSE
  )

  df <- dplyr::select(df, -dplyr::contains("Margin.of.Error"))

  df$geoid <- stringr::str_extract(df$Geography, "(?<=US)\\d+")
  #creates a string of only the digits that follow "US"

  df$state_fips <- as.character(substr(df$geoid, 1, 2))
  df$state_county_fips <- as.character(substr(df$geoid, 1, 5))
  df$tract_fips <- dplyr::case_when(
    stringr::str_starts(df$Geography, "140") ~
      as.character(substr(df$geoid,6,11)),
    TRUE ~ NA_character_
  )
  df$year <- year
  df$geography_level <- dplyr::case_when(
  stringr::str_starts(df$Geography, "140") ~ "tract",
  stringr::str_starts(df$Geography, "050") ~ "county",
  stringr::str_starts(df$Geography, "040") ~ "state",
  stringr::str_starts(df$Geography, "010") ~ "nation",
  TRUE ~ "other"
  )

  df <- dplyr::relocate(.data = df,
                        geoid,
                        state_fips,
                        state_county_fips,
                        tract_fips,
                        year,
                        geography_level
                        )

  names(df) <- names(df) |>
    stringr::str_replace_all("Speak\\.only\\.English", "english_only") |>
    stringr::str_replace_all("Speak\\.English\\.very\\.well", "very_well") |>
    stringr::str_replace_all("Speak\\.English\\.less\\.than\\.very\\.well",
                             "less_than") |>
    stringr::str_replace_all("\\.", "_") |>
    stringr::str_replace_all("_+", "_") |>
    stringr::str_remove("_$") |>
    stringr::str_replace("^Estimate_Total$", "total_population") |>
    stringr::str_remove("^Estimate_Total_") |>
    stringr::str_to_lower()

  output_file <- sub("\\.csv$", "_clean.csv", langdata)

  write.csv(
    df, output_file, row.names = FALSE
  )

  return(df)
}
