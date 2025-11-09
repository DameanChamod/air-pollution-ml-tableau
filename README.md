# 🌍 Air Pollution Prediction Dashboard (R + Tableau)

### 🔬 Machine Learning + Data Visualization Project

This project combines **R (tidymodels)** and **Tableau Public** to predict and visualize **Air Quality Index (AQI)** levels across Indian cities.

---

## 📁 Project Overview

1️⃣ **Data Cleaning and Preparation** — Using R:
- Cleaned raw air quality data (`air_quality.csv`)
- Fixed missing values and standardized column names
- Engineered time features (month, year)
- Saved cleaned dataset for modeling

2️⃣ **Model Training** — Random Forest (Ranger)
- Built regression model using `tidymodels` + `ranger`
- Evaluated performance (RMSE ≈ 27.8, R² ≈ 0.91)
- Exported predictions for Tableau visualization

3️⃣ **Visualization** — Tableau Public Dashboard
- Compared Actual vs Predicted AQI
- Displayed Top Polluted Cities
- Monthly AQI Trends
- AQI Error Over Time
- Interactive filters by City and Year


---

## 🌐 Live Tableau Dashboard
🔗 **[View the Interactive Dashboard on Tableau Public](https://public.tableau.com/views/AirPollutionPredictionDashboardRTableau/Dashboard1?:language=en-GB&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)
---

## 🧠 Tech Stack

| Component | Tools / Packages |
|------------|------------------|
| Language | R (tidyverse, tidymodels, ranger, lubridate) |
| Visualization | Tableau Public |
| Data | CPCB / Air Quality Dataset |
| Version Control | Git + GitHub |

---

## ⚙️ Project Structure

aqi_project/
├── data/
│ ├── raw/air_quality.csv
│ └── processed/air_quality_clean.csv
├── models/rf_quick_fit.rds
├── outputs/
│ ├── aqi_predictions_full.csv
│ ├── feature_importance.csv
│ └── tableau_aqi_predictions.csv
├── R/
│ ├── 01_setup.R
│ ├── 02_clean.R
│ ├── 03_model.R
│ └── 04_export_for_tableau.R
├── README.md
