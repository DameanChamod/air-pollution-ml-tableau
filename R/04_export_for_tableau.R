suppressPackageStartupMessages({
  library(tidyverse); library(lubridate); library(here)
})

# Input from Step 3
preds_full_path <- here::here("outputs","aqi_predictions_full.csv")
stopifnot(file.exists(preds_full_path))

df <- readr::read_csv(preds_full_path, show_col_types = FALSE)

# Ensure types & add errors for analysis in Tableau
df2 <- df %>%
  mutate(
    date = as.Date(date),                 # Tableau likes Date
    year = year(date),
    month = month(date, label = TRUE, abbr = TRUE),
    error = predicted - aqi,
    abs_error = abs(error)
  ) %>%
  relocate(city, date, year, month, aqi, predicted, error, abs_error)

# Write a clean CSV for Tableau Public
out <- here::here("outputs","tableau_aqi_predictions.csv")
readr::write_csv(df2, out)
message("✅ Exported: ", out)
