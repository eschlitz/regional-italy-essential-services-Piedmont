# 01 - Schools per 1,000 school-age residents, by province
source("R/functions.R")

school_year <- "2023-2024"

# ---- Population by age -------------------------------------------------------
# The age is written only on the first row of each group; numbers use "." for thousands
population <- read.csv(
  file.path(data_dir, "school_age_population.csv"),
  colClasses = "character", strip.white = TRUE, na.strings = "",
  col.names = c("age", "province", "residents")
) |>
  fill(age) |>
  transmute(
    province  = str_to_upper(province),
    age       = as.numeric(str_extract(age, "\\d+")),
    residents = as.numeric(str_remove_all(residents, "\\."))
  )

# ---- Schools -----------------------------------------------------------------
schools <- read.csv2(file.path(data_dir, "schools_2023_2024.csv"), colClasses = "character") |>
  filter(Annoscolastico == school_year) |>
  transmute(
    province     = str_to_upper(Provincia),
    municipality = str_to_upper(str_trim(Comune)),
    level        = str_sub(Gradoscolastico, 1, 1)  # 1 preschool, 2 primary, 3 lower, 4 upper secondary
  )

# ---- Indicators --------------------------------------------------------------
summarise_schools <- function(territory, population, schools) {
  residents <- function(from, to) sum(population$residents[between(population$age, from, to)])
  tibble(
    territory,
    schools_per_1000_aged_6_18           = 1000 * sum(schools$level != "1") / residents(6, 18),
    lower_secondary_per_1000_aged_11_13  = 1000 * sum(schools$level == "3") / residents(11, 13),
    upper_secondary_per_1000_aged_14_18  = 1000 * sum(schools$level == "4") / residents(14, 18),
    municipalities_with_lower_secondary  = n_distinct(schools$municipality[schools$level == "3"]),
    municipalities_with_upper_secondary  = n_distinct(schools$municipality[schools$level == "4"])
  )
}

by_province <- map(sort(provinces$province), \(name) {
  key <- str_to_upper(name)
  summarise_schools(name, filter(population, province == key), filter(schools, province == key))
})

bind_rows(summarise_schools("Piedmont", population, schools), by_province) |>
  save_output("school_density.csv")
