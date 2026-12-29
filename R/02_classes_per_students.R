# 02 - Classes and schools per 100 students, with Italy and the North-west as benchmarks
source("R/functions.R")

year  <- 2023
areas <- c("IT", "ITC", "ITC1", paste0("ITC1", 1:8))

# quote = "" is needed: a misplaced quote in the header hides the first data row
read_level <- function(file, level) {
  read.csv(file.path(data_dir, file), quote = "") |>
    filter(TIME_PERIOD == year, DATA_TYPE %in% c("CLAS", "ENR", "SCHO"), REF_AREA %in% areas) |>
    select(REF_AREA, Territorio, DATA_TYPE, Osservazione) |>
    pivot_wider(names_from = DATA_TYPE, values_from = Osservazione) |>
    transmute(
      REF_AREA, Territorio,
      "{level}_classes_per_100_students" := 100 * CLAS / ENR,
      "{level}_schools_per_100_students" := 100 * SCHO / ENR
    )
}

list(
  read_level("preschool.csv", "preschool"),
  read_level("lower_secondary.csv", "lower_secondary"),
  read_level("upper_secondary.csv", "upper_secondary")
) |>
  reduce(full_join, by = c("REF_AREA", "Territorio")) |>
  arrange(match(REF_AREA, areas)) |>
  mutate(territory = recode(Territorio, "Italia" = "Italy", "Nord-ovest" = "North-west Italy",
                            "Piemonte" = "Piedmont"), .before = 1) |>
  select(territory, area_code = REF_AREA, contains("classes"), contains("schools")) |>
  save_output("classes_and_schools_per_students.csv")
