suppressPackageStartupMessages({
  library(tidyverse); library(lubridate); library(janitor); library(here)
})

set.seed(123)

raw_path   <- here::here("data","raw","air_quality.csv")
clean_path <- here::here("data","processed","air_quality_clean.csv")

stopifnot(file.exists(raw_path))

raw <- readr::read_csv(raw_path, show_col_types = FALSE)

# Clean names (lower_snake); 'Date' becomes 'date', 'PM2.5' -> 'pm2_5'
dat <- raw %>%
  janitor::clean_names() %>%
  mutate(
    date = parse_date_time(
      date, orders = c("Y-m-d H:M:S","Y-m-d","d/m/Y H:M:S","d/m/Y"), tz = "UTC"
    ),
    month = month(date, label = TRUE, abbr = TRUE),
    year  = year(date)
  )

# Ensure numerics are numeric (some CSVs read them as char)
pollutants <- c("pm2_5","pm10","no","no2","nox","nh3","co","so2","o3","benzene","toluene","xylene","aqi")
dat <- dat %>% mutate(across(any_of(pollutants), ~ suppressWarnings(as.numeric(.x))))

# Keep rows where target exists
dat <- dat %>% filter(!is.na(aqi))

# Basic sanity check
message("Rows: ", nrow(dat), " | Cols: ", ncol(dat))

readr::write_csv(dat, clean_path)
message("✅ Saved: ", clean_path)
