# Piedmont Essential Services

How well are schools, pharmacies and doctors' surgeries spread across the eight provinces of
Piedmont, Italy? This project uses R and open data to compare them with the resident population
or with the number of students.

## Questions

1. How many schools are there for every 1,000 school-age residents?
2. How many classes and schools are there for every 100 students, compared with Italy?
3. How many pharmacies are there for every 1,000 residents?
4. How many surgeries of family doctors and paediatricians are there for every 1,000 residents?

## Contents

| File | Purpose | Output |
|---|---|---|
| `R/functions.R` | Settings, province table, shared functions | - |
| `R/01_school_density.R` | Question 1 | `school_density.csv` |
| `R/02_classes_per_students.R` | Question 2 | `classes_and_schools_per_students.csv` |
| `R/03_pharmacies.R` | Question 3 | `pharmacies.csv` |
| `R/04_doctor_surgeries.R` | Question 4 | `doctor_surgeries.csv` |
| `R/run_all.R` | Runs the four scripts | - |
| `data/raw/` | Original data | - |
| `data/DATA_SOURCES.txt` | Origin, links and variables of each file | - |

## Main results

- Verbano-Cusio-Ossola has the most schools per school-age resident (8.6 per 1,000, against a regional value of 5.6).
- Pharmacies range from 0.49 per 1,000 residents in Vercelli to 0.34 in Torino.
- Surgeries range from 1.38 per 1,000 residents in Verbano-Cusio-Ossola to 0.71 in Torino.

## Method

- **Schools.** Preschools are excluded from the total. Lower secondary schools are compared with residents aged 11-13, upper secondary schools with residents aged 14-18.
- **Pharmacies.** Each pharmacy is assigned to the province named by its local health authority (ASL). One pharmacy in Valle d'Aosta is excluded.
- **Surgeries.** The source has one row for each doctor in each surgery. Every address is counted once, in the province where it is located. Surgeries marked as closed are excluded.
- **Regional values** are calculated from the totals, not as averages of the provinces.

## Usage

1. Install the packages: `install.packages(c("dplyr", "tidyr", "stringr", "purrr"))`. R 4.1 or later is required.
2. Run from the repository root:

```r
source("R/run_all.R")
```

Each numbered script can also be run on its own.

## Limitations

- The reference years differ: students 2023, schools 2023/24, population by age 1 January 2024, surgeries March 2021, pharmacies 2025. Pharmacies and surgeries are compared with the population on 1 January 2021.
- ASL areas do not always match provinces: some pharmacies are counted in a neighbouring province.
- The regional school register lists sites, branches and courses separately. It has 756 upper secondary records, against 406 schools in the Istat data, so questions 1 and 2 are not directly comparable.
- Different spellings of the same address can make one surgery count twice.
- The figures measure how many facilities exist, not their size, opening hours or distance from residents.

## Source

Regione Piemonte open data (CC BY 4.0) and Istat. See `data/DATA_SOURCES.txt`.
