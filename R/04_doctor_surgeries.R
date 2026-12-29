# 04 - Surgeries of family doctors and paediatricians per 1,000 residents
# Each row of the source is a doctor in a surgery. Here each address counts once,
# in the province where it is located, whatever the number of doctors.
source("R/functions.R")

# Upper case, without punctuation or repeated spaces
clean_address <- function(x) str_squish(str_replace_all(str_to_upper(x), "[^A-Z0-9]", " "))

surgeries <- read.csv2(file.path(data_dir, "doctor_surgeries.csv"), colClasses = "character") |>
  filter(!str_detect(str_to_upper(DENOMINAZAMBULATORIO), "\\bCHIUSO\\b")) |>  # marked as closed
  transmute(
    municipality = ISTATCOMUNEAMB,
    street       = clean_address(INDIRIZZOAMB),
    number       = clean_address(NUMEROCIVICOAMB),
    province     = province_from_istat(ISTATCOMUNEAMB)
  ) |>
  filter(!is.na(province), street != "") |>
  distinct()

rate_by_province(surgeries$province, "surgeries") |>
  save_output("doctor_surgeries.csv")
