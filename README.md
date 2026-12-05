# geoACS
geoACS is an R package designed to clean, organize, and analyze longitudinal American Community Survey (ACS) and Census data. The package was initially developed to support language analysis using ACS Table C16001, but its long-term goal is to provide a framework for transforming Census and ACS tables into GIS-friendly datasets and supporting geographic and temporal analysis workflows.

Many ACS and Census tables are distributed in formats that are difficult to integrate across years, geographies, and analysis environments. geoACS addresses this challenge by standardizing geographic identifiers, preserving FIPS codes, generating consistent variable names, and creating longitudinal datasets that can be readily used in statistical analysis, mapping, and visualization.

The package is intended for researchers, planners, GIS professionals, librarians, students, and policymakers who need to work with ACS and Census data over time.

## Using this package
Because the package is organized as a workflow, the functions should be run in sequence: first clean_c16001() to standardize raw ACS files, then build_longitudinal_dataset() to combine cleaned files, and finally plot_tract_timeline() (or other analysis functions) using the resulting master dataset.

## Example:
raw_data <- system.file(
  "extdata",
  "ACSDT5Y2024.C16001-Data.csv",
  package = "geoACS"
)

cleaned <- clean_c16001(
  raw_data,
  year = 2024
)

files <- c(
  system.file(
    "extdata",
    "ACSDT5Y2021.C16001-Data_clean.csv",
    package = "geoACS"
  ),
  system.file(
    "extdata",
    "ACSDT5Y2022.C16001-Data_clean.csv",
    package = "geoACS"
  ),
  system.file(
    "extdata",
    "ACSDT5Y2023.C16001-Data_clean.csv",
    package = "geoACS"
  )
)
 
master <- build_longitudinal_dataset(
  files = files,
  "tract_master.csv"
)

print(master)

plot_tract_timeline(
  master,
  language = "french_haitian_or_cajun",
  target_geoid = "11001000702"
)

## AI Use Statement
Artificial intelligence tools were used during the development of this project to assist with package documentation and code review.
All package functionality, analysis goals, data-processing logic, and software design decisions were developed and implemented by the author.

### AI Tools Used:
Microsoft Copilot (GPT-5)

