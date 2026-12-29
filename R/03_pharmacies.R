# 03 - Pharmacies per 1,000 residents, by province of the local health authority (ASL)
source("R/functions.R")

pharmacies <- read.csv2(file.path(data_dir, "pharmacies.csv"), colClasses = "character") |>
  # One pharmacy is in Valle d'Aosta but belongs to a Piedmont health authority
  filter(!is.na(province_from_istat(cod_istat))) |>
  mutate(
    province = case_when(
      str_detect(desc_azienda, "TORINO")      ~ "Torino",
      str_detect(desc_azienda, "CUNEO")       ~ "Cuneo",
      str_detect(desc_azienda, "ALESSANDRIA") ~ "Alessandria",
      str_detect(desc_azienda, "VERCELLI")    ~ "Vercelli",
      str_detect(desc_azienda, "NOVARA")      ~ "Novara",
      str_detect(desc_azienda, "ASTI")        ~ "Asti",
      str_detect(desc_azienda, "BIELLA")      ~ "Biella",
      str_detect(desc_azienda, "VERBANO")     ~ "Verbano-Cusio-Ossola"
    )
  )
stopifnot(!anyNA(pharmacies$province))

rate_by_province(pharmacies$province, "pharmacies") |>
  save_output("pharmacies.csv")
