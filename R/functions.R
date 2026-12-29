# Shared settings, province table and helper functions

suppressPackageStartupMessages({
  library(dplyr)
  library(tidyr)
  library(stringr)
  library(purrr)
})

data_dir   <- "data/raw"
output_dir <- "output"

# Provinces of Piedmont: Istat code and resident population on 1 January 2021
provinces <- tribble(
  ~code, ~province,              ~population,
  "001", "Torino",                   2219206,
  "002", "Vercelli",                  166584,
  "003", "Novara",                    362925,
  "004", "Cuneo",                     581798,
  "005", "Asti",                      209390,
  "006", "Alessandria",               409392,
  "096", "Biella",                    170724,
  "103", "Verbano-Cusio-Ossola",      154926
)

# Province from a six-digit Istat municipality code (NA outside Piedmont)
province_from_istat <- function(istat_code) {
  provinces$province[match(substr(istat_code, 1, 3), provinces$code)]
}

# Facilities per 1,000 residents, by province and for the whole region
rate_by_province <- function(province, count_name) {
  counts <- provinces |>
    left_join(count(tibble(province), province), by = "province") |>
    transmute(territory = province, n = coalesce(n, 0L), population)
  region <- summarise(counts, territory = "Piedmont", n = sum(n), population = sum(population))
  bind_rows(region, arrange(counts, desc(n / population))) |>
    mutate(per_1000_residents = round(1000 * n / population, 3)) |>
    rename("{count_name}" := n)
}

save_output <- function(data, file) {
  write.csv(data, file.path(output_dir, file), row.names = FALSE)
  print(as.data.frame(data))
}
