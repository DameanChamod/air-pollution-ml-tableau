# ---- minimal setup (no renv) ----
pkgs <- c("tidyverse","lubridate","tidymodels","ranger","vip","here","readr","janitor")
to_install <- setdiff(pkgs, rownames(installed.packages()))
if (length(to_install)) install.packages(to_install, dependencies = TRUE)
invisible(lapply(pkgs, library, character.only = TRUE))

dir.create(here::here("data","raw"), recursive = TRUE, showWarnings = FALSE)
dir.create(here::here("data","processed"), recursive = TRUE, showWarnings = FALSE)
dir.create(here::here("models"), showWarnings = FALSE)
dir.create(here::here("outputs"), showWarnings = FALSE)
dir.create(here::here("dashboard","screenshots"), recursive = TRUE, showWarnings = FALSE)

message("✅ Setup complete (no renv).")
