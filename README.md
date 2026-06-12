# Gravity-model-BIT-and-International-trade-
# Structural Gravity Model Estimation (Yotov et al. Methodology)

## 📌 Overview
This repository contains the data pipeline and econometric estimation of the **Structural Gravity Model of Trade**, following the gold standard methodology outlined by Yotov, Piermartini, Monteiro, and Larch ("An Advanced Guide to Trade Policy Analysis"). 

The project was developed using a hybrid workflow: **Python** for large-scale data engineering and **Stata** for high-dimensional fixed effects econometric estimation.

## 🛠️ Tech Stack & Workflow
The project is divided into two main execution phases:
1. **Data Wrangling (Python):** Merging, cleaning, and structuring directional trade flows (e.g., IMF DOTS / UN Comtrade) with bilateral gravity matrices (CEPII).
2. **Econometric Estimation (Stata):** Implementing Poisson Pseudo-Maximum Likelihood (PPML) with multi-way fixed effects.

## 📊 Methodology & Implementation

### Phase 1: Data Engineering (Python)
* **Libraries:** `pandas`, `numpy`, `os`.
* **Tasks:** * Cleaned and filtered directional trade matrices.
  * Handled missing values and generated square panels to account for zero-trade flows.
  * Exported the final structured dataset into Stata-readable formats (`.dta` / `.csv`).

### Phase 2: Econometric Estimation (Stata)
* **Commands:** `ppmlhdfe`, `reghdfe`
* **Fixed Effects Model:**
  * **Exporter-Time Fixed Effects** to control for outward multilateral resistance terms.
  * **Importer-Time Fixed Effects** to control for inward multilateral resistance.
  * **Pair Fixed Effects** to address the endogeneity of trade policy variables (RTAs/FTAs).
* **Estimator:** PPML to obtain unbiased elasticities in the presence of heteroscedasticity and zero trade.

## 🗂️ Repository Structure
* `/python_scripts`: Jupyter Notebooks / `.py` files containing the data preparation pipeline.
* `/stata_do_files`: `.do` files executing the PPML gravity regressions and robustness checks.
* `/data_sample`: Sample architecture of the datasets used (excluding proprietary data).
* `README.md`: Project documentation.

## 📈 Key Technical Skills Demonstrated
* Efficient data manipulation and merging of multi-gigabyte datasets using Python.
* Advanced econometric modeling with high-dimensional fixed effects in Stata.
