suppressPackageStartupMessages({
  library(tidyverse); library(tidymodels); library(ranger); library(vip); library(here)
})

set.seed(123)

# 1) Load cleaned data
data <- readr::read_csv(here::here("data","processed","air_quality_clean.csv"), show_col_types = FALSE)

# 2) Ensure column names expected by the model
# Your file has: city, date, pm2_5, pm10, no, no2, n_ox, nh3, co, so2, o3, benzene, toluene, xylene, aqi, aqi_bucket, month, year
# Create a 'nox' alias from 'n_ox' for modeling convenience
if ("n_ox" %in% names(data) && !"nox" %in% names(data)) {
  data <- data %>% mutate(nox = n_ox)
}

# 3) Keep only rows with needed predictors present
required_num <- c("pm2_5","pm10","no","no2","nox","nh3","co","so2","o3","benzene","toluene","xylene")
data <- data %>% drop_na(any_of(required_num))

# 4) Train/test split
split <- initial_split(data, prop = 0.8, strata = aqi)
train_data <- training(split)
test_data  <- testing(split)

# 5) Recipe (include your categorical/time fields)
rec <- recipe(
  aqi ~ pm2_5 + pm10 + no + no2 + nox + nh3 + co + so2 + o3 +
    benzene + toluene + xylene + year + month + city,
  data = train_data
) %>%
  step_dummy(all_nominal_predictors()) %>%
  step_normalize(all_numeric_predictors())

# 6) Baseline random forest
rf_spec <- rand_forest(mtry = 5, trees = 300, min_n = 5) %>%
  set_engine("ranger", importance = "impurity") %>%
  set_mode("regression")

wf <- workflow() %>% add_recipe(rec) %>% add_model(rf_spec)

# 7) Fit & evaluate
fit_quick <- fit(wf, data = train_data)

preds <- predict(fit_quick, test_data) %>%
  bind_cols(test_data %>% select(aqi))

metrics_tbl <- yardstick::metrics(preds, truth = aqi, estimate = .pred)
print(metrics_tbl)

# 8) Save predictions for Tableau
dir.create(here::here("outputs"), showWarnings = FALSE)
keep_cols <- intersect(c("city","date","aqi"), names(test_data))
preds_full <- test_data %>% select(all_of(keep_cols)) %>%
  bind_cols(predicted = preds$.pred)

readr::write_csv(preds_full, here::here("outputs","aqi_predictions_full.csv"))
message("✅ Predictions saved: outputs/aqi_predictions_full.csv")

# 9) Save model & feature importance
dir.create(here::here("models"), showWarnings = FALSE)
saveRDS(fit_quick, here::here("models","rf_quick_fit.rds"))
message("✅ Model saved: models/rf_quick_fit.rds")

rf_engine <- try(extract_fit_engine(fit_quick), silent = TRUE)
if (!inherits(rf_engine, "try-error")) {
  vi_tbl <- vip::vi(rf_engine) %>% arrange(desc(Importance))
  readr::write_csv(vi_tbl, here::here("outputs","feature_importance.csv"))
  message("📊 Feature importance saved: outputs/feature_importance.csv")
} else {
  message("ℹ️ Skipping VIP (could not extract engine).")
}
