# EcoMetrics: Engineering an Orchestrated dbt + DuckDB Climate Platform & Advanced Inferential Modeling (GEE • Wilcoxon • Mann-Whitney)

<!-- 1. الشارات (Badges) - تشمل أدوات الهندسة والإحصاء المتقدم -->
![Python](https://img.shields.io/badge/Python-3.x-blue)
![dbt Core](https://img.shields.io/badge/dbt--Core-Data__Build__Tool-orange)
![DuckDB](https://img.shields.io/badge/DuckDB-Latest-yellow.svg?style=flat-square&logo=duckdb)
![Apache Airflow](https://img.shields.io/badge/Apache__Airflow-Orchestration-green)
![SciPy](https://img.shields.io/badge/SciPy-Advanced__Inference-blueviolet)
![Statsmodels](https://img.shields.io/badge/Statsmodels-GEE__Regression-purple)
![Power BI](https://img.shields.io/badge/Power__BI-Dashboard-gold)
![Pandas](https://img.shields.io/badge/Pandas-Data__Analysis-150458?logo=pandas)
![Matplotlib](https://img.shields.io/badge/Matplotlib-Visualization-blue)

## 📝 Project Overview
**EcoMetrics** is an end-to-end analytics engineering platform designed to diagnose global climate dynamics and the systemic impact of the renewable energy transition since 1950. This project showcases a robust Modern Data Stack (MDS) integration combined with rigorous, non-parametric and longitudinal statistical inference to isolate macro-environmental patterns.

The core infrastructure leverages **Apache Airflow** for workflow orchestration, **DuckDB** as a lightning-fast local OLAP datastore, and **dbt Core** to execute a modular, multi-layered data modeling strategy (`staging` ──> `intermediate` ──> `marts`). 

Going beyond standard business intelligence, the platform initiates deep-dive **Exploratory Data Analysis (EDA)** within Python (Jupyter Notebooks)—utilizing diagnostic visualizations (**Histograms, Box Plots, and Joint Time-Series Trend Lines**) alongside **Correlation Coefficient Matrices** to map data distributions, identify multi-variable correlations, and analyze long-term evolutionary trends across all core domains (**emissions, temperature anomalies, and renewable energy integration**) simultaneously. 

This comprehensive visual diagnostics phase lays the mathematical foundation for **Advanced Inferential Statistics** via `SciPy` & `Statsmodels`—specifically deploying **Generalized Estimating Equations (GEE)** for longitudinal panel data, and **Wilcoxon Signed-Rank** & **Mann-Whitney U** tests to statistically validate climate justice anomalies and energy transition impacts. The finalized insights are beautifully synthesized into an interactive **Power BI** enterprise dashboard.

---

## 📁 Project Structure

This repository is structured to maintain a strict separation of concerns between data orchestration, transformation, modeling, and business intelligence:
```
├── airflow/
│   └── dags/
│       └── climate_pipeline.py                 # Airflow DAG for orchestration
├── data/
│   ├── climate_analysis.duckdb                 # Local DuckDB production database
│   └── raw/                                    # Raw environmental source files (OWID)
│       ├── annual_temperature_anomalies.csv
│       ├── country_classification_raw.csv
│       ├── owid_annual_co2_emissions.csv
│       └── renewable_energy_raw.csv
├── dbt_project/
│   └── climate_analysis/
│       ├── dbt_project.yml                     # dbt project configuration
│       ├── profiles.yml                        # dbt connection profiles
│       └── models/
│           ├── staging/                        # Layer 1: Raw data cleaning & type casting
│           ├── intermediate/                   # Layer 2: Complex joins & business logic
│           └── marts/                          # Layer 3: Dimension & Fact tables for BI
├── docs/                                       # Independent Project Documentation Folder
│   └── images/                                 # Dashboard Preview & Statistical Plots
│       ├── global_temp_vs_emissions.png
│       ├── global_renewables_share.png
│       ├── total_emissions_by_country.png
│       ├── avg_temp_anomaly_by_country.png
│       ├── avg_renewables_by_country.png
│       └── country_metrics_map.png
├── notebooks/
│   ├── climate_analysis.ipynb                  # EDA & Advanced Inferential Statistical Modeling
│   ├── download_data.py                        # Automated ingestion script
│   ├── import_raw_data.py                      # DuckDB raw loading script
│   └── setup_database.py                       # Database initialization script
├── Climate_Analysis_Dashboard.pbix             # Production Power BI Dashboard file
├── requirements.txt                            # Project environment dependencies
└── .gitignore
```
---

## 📦 Data Sources

The analytical models in this platform are driven by verified global datasets curated by **Our World in Data (OWID)**. The ingestion layer processes four core data vectors to facilitate both longitudinal panel analysis and cross-sectional climate justice profiling:

| Source Dataset | Target Local File | Core Metrics & Description | Temporal Scope |
| :--- | :--- | :--- | :--- |
| **CO₂ Emissions** | `owid_annual_co2_emissions.csv` | Annual production-based CO₂ outputs, cumulative historical emissions, and per-capita metrics. | 1950 – Present |
| **Temperature Anomalies** | `annual_temperature_anomalies.csv` | Global and regional surface temperature deviations measured against historical baseline averages. | 1950 – Present |
| **Renewable Energy Share** | `renewable_energy_raw.csv` | Percentage share of renewable energy sources (hydro, solar, wind, etc.) in the total electricity generation mix. | 1950 – Present |
| **Income Classification** | `country_classification_raw.csv` | World Bank country economy classifications (Low, Lower-Middle, Upper-Middle, High Income) used for climate equity analysis. | Static / Analytical |

## 🏗️ Technical Architecture & Data Flow

The platform implements a Modern Data Stack (MDS) architecture built on an automated **ELT (Extract-Load-Transform)** paradigm. Data flows seamlessly from raw external sources to high-performance analytical storage, structured layers, and downstream consumption applications:

```text
 ┌────────────────────────┐
 │  Raw OWID CSV Sources  │
 └───────────┬────────────┘
             │
             ▼  [ Orchestrated by Apache Airflow ]
 ┌────────────────────────┐
 │   DuckDB Data Store    │ ◄─── [ In-Memory OLAP Compute Engine ]
 └───────────┬────────────┘
             │
             ▼  [ Executed via dbt Core ]
 ┌─────────────────────────────────────────────────────────────────┐
 │                       dbt Modeling Layers                       │
 │                                                                 │
 │   stg_  (Staging)      ──►  int_ (Intermediate)  ──►  mart_     │
 │  (Cleaning & Casting)     (Complex Core Joins)    (Final Tables)│
 └───────────────────────────┬───────────────────────────┬─────────┘
                             │                           │
                             ▼                           ▼
 ┌───────────────────────────────────────────────────┐     ┌────────────────────┐
 │             Advanced Python Pipeline              │     │  Power BI Desktop  │
 │       [ Jupyter Analytical Environment ]          │     │ (Interactive BI)   │
 │                                                   │     └────────────────────┘
 │  1. EDA & Diagnostics (Histograms • Box Plots)    │
 │  2. Cross-Domain Correlations & Joint Trends      │
 │  3. Inferential Modeling (GEE • Non-Parametric)   │
 └───────────────────────────────────────────────────┘
```
---

## 🛠️ Tech Stack & Tooling Capabilities

The EcoMetrics platform is powered by a carefully selected stack designed for local high-performance OLAP operations, automated orchestration, modular data modeling, and deep statistical inference:

| Layer / Component | Technology | Strategic Role in EcoMetrics |
| :--- | :--- | :--- |
| **Orchestration** | **Apache Airflow** | Automates the complete data lifecycle; manages task dependencies and schedules ingestion workflows securely. |
| **Storage & Compute** | **DuckDB** | Acts as the local column-oriented OLAP datastore; delivers lightning-fast vectorized query execution directly on parquet/csv boundaries. |
| **Data Transformation** | **dbt Core** | Controls the `T` in ELT; builds modular SQL pipelines using a strict multi-layer framework (`staging` ──> `intermediate` ──> `marts`) with built-in testing. |
| **Advanced Inference & EDA** | **Python** <br>*(Statsmodels / SciPy)* | Drives the data science lifecycle; covers multi-variable EDA diagnostics (histograms, box plots), cross-domain correlation matrices, and advanced longitudinal modeling (GEE, Wilcoxon, Mann-Whitney U). |
| **Business Intelligence** | **Power BI Desktop** | Translates the final analytics `marts` into an interactive enterprise dashboard featuring dynamic heatmaps and cross-filtered temporal trends. |

> **Why this stack?** By combining a localized Modern Data Stack (Airflow + dbt + DuckDB) with advanced data science capabilities in Python, the architecture eliminates the high compute costs of cloud warehouses during the development phase while maintaining identical production-level modeling standards.


## 📊 Statistical Methodology & Inferential Framework

To bypass the limitations of standard business intelligence and isolate true causal signals from environmental noise, the platform implements a rigorous non-parametric and longitudinal statistical inference framework inside Python (`SciPy` & `Statsmodels`). The analytical pipeline is structured into four theoretical phases:

### 1. Exploratory Diagnostics & Emissions-Temperature Correlation
* **Objective:** Diagnose baseline data distributions and visually inspect the co-trending relationship between carbon production and climate anomalies before formal modeling.
* **Methodology & Visuals:** 
  * **Box Plots:** Deployed to analyze the distribution, central tendency, and identify the behavior of outliers across the core dataset.
  * **Time-Series Line Plots:** Utilized to verify if global $CO_2$ emissions and temperature anomalies move synchronously in a combined upward escalating trajectory over time.
  * **Scatter Plots:** Executed to examine the spatial correlation and geometric alignment of data points, confirming visually whether the relationship mirrors a linear regression pattern.
* **Statistical Metric:** Calculation of the **Pearson correlation coefficient ($r$)** computed *strictly* between total $CO_2$ emissions and temperature anomalies to quantify the strength of their linear association.

### 2. Non-Parametric Cross-Sectional Analysis: Mann-Whitney U Test
* **Objective:** Assess climate justice by determining if environmental burdens and climate impacts differ fundamentally between separate socioeconomic tiers.
* **Methodology:** The **Mann-Whitney U** test is deployed to compare Developed nations against Developing nations. This cross-sectional framework evaluates who acts as the primary driver of global environmental degradation (the cause / total emissions) versus who bears the disproportionate physical brunt of climate volatility (the effect / temperature anomalies).

### 3. Non-Parametric Paired Analysis: Wilcoxon Signed-Rank Test
* **Objective:** Test whether the sharp structural pivot in renewable energy deployment post-2000 translated into a statistically significant structural break in emissions growth trajectories.
* **Methodology:** A paired **Wilcoxon Signed-Rank** test is executed on the cohort of **"Leader" nations** in the green transition. It directly compares the **Pre-2000 era** (characterized by stagnant, normal renewable growth) against the **Post-2000 era** (characterized by an explosive, massive surge in renewable integration) to determine if there is a statistically verified difference in their annual emissions growth rates (`growth_rate`) between these two historical blocks.

### 4. Longitudinal Panel Modeling: Generalized Estimating Equations (GEE)
* **Objective:** Quantify the population-averaged, continuous causal impact of renewable energy penetration on the annual emissions growth rate while controlling for intra-cluster correlation.
* **Methodology:** Standard Ordinary Least Squares (OLS) regressions fail due to the temporal dependency of longitudinal panel data (repeated measures per country). The **GEE model** is deployed with a **Gaussian** family link and an **Exchangeable** working correlation structure to isolate the true statistical effect of the continuous independent variable (`renewables_share_elec`) on the dependent variable (`growth_rate`) across time.


---

## 📊 Empirical Findings & Inferential Results

This section details the empirical results derived from executing our four-phase statistical framework, directly mapping analytical outputs to macro-environmental insights.

### 1. Global Phase Emissions-Temperature Baseline
* **Statistical Association:** The Pearson correlation matrix over the 75-year horizon yielded an exceptionally strong positive linear relationship ($r = 0.91$). 
* **Explanatory Power:** The calculated coefficient of determination ($R^2 \approx 83\%$) proves that 83% of the inter-annual variance in global temperature anomalies is statistically driven by shifts in cumulative $CO_2$ production.
* **Distributional Behavior:** Boxplot diagnostics identified increased dispersion and volatile widening at higher emission levels, indicating that anthropogenic warming is amplifying short-term natural decadal oscillations.

### 2. Socioeconomic Cross-Sections (Mann-Whitney U Test)
* **The Drivers ($CO_2$ Emissions):** The test rejected the null hypothesis with a highly significant result ($p = 0.0010$). Proportional auditing reveals a severe equity gap: **24.0%** of Developed nations operate as "Giant Emitters" (exceeding the global baseline mean) compared to a mere **9.4%** of Developing nations.
* **The Impact (Temperature Anomalies):** Distributional shifts are statistically significant ($p = 0.0137$). While Developing nations endure a higher and more precarious baseline temperature, Developed nations exhibit higher climate volatility, with **33.3%** experiencing extreme, wide-amplitude anomaly swings compared to **15.6%** of Developing states.

### 3. The Renewable Energy System Matrix
* **Central Tendencies:** The global grid integration baseline from 1985–Present shows a deceptive stability, with an aggregate mean of **29.16%** and a median of **29.87%**.
* **Structural Break Identification:** Distribution histograms (12 bins) unmasked a prominent multi-modal shape separated by clear empty bins. This unmasked a definitive structural break occurring between the **late 1990s and early 2000s**, proving that global averages are a "deceptive balance" pulled between an old era of stagnation and a modern era of rapid penetration.

### 4. Transition Causality & Decoupling (Leaders Cohort)
* **Paired Era Shifting (Wilcoxon Signed-Rank Test):** Evaluated on the dynamically isolated cohort of green transition "Leaders", the paired comparison of annual emissions growth rates (`growth_rate`) between the Pre-2000 and Post-2000 eras yielded a non-significant P-value ($p = 0.9628$). Moving into the high-penetration renewable era has not uniformly broken the historical emissions growth trajectory across the group block.
* **Continuous Longitudinal Impact (GEE Panel Model):** 
  The Generalized Estimating Equations model under an Exchangeable correlation structure confirmed the macro-system inertia:
  
  $$\text{growth\_rate}_{it} = \beta_0 + \beta_1(\text{renewables\_share\_elec}_{it}) + \epsilon_{it}$$
  
  * **Estimated Coefficient ($\beta_1$):** $1.634 \times 10^{-5}$
  * **Statistical Significance:** $p = 0.923$ (Non-Significant)
* **Empirical Synthesis:** The GEE model robustly demonstrates that the nascent decarbonization effect of renewable grid expansion is currently being entirely overwhelmed and neutralized by opposing macro forces, specifically aggressive economic and industrial expansion. To transform this structural energy shift into a statistically detectable climate victory, a massive, non-linear acceleration in deployment velocity is required.

---

## ⚙️ Getting Started & Local Setup

Follow this step-by-step guide to replicate the EcoMetrics platform on your local machine.

### 1. Prerequisites
Before initiating the setup, ensure your local environment meets the following requirements:
* **Python 3.9 – 3.11:** Highly recommended for optimal stability with `dbt-core` and `apache-airflow`.
* **Git:** For repository cloning.
* **Operating System Note:** Apache Airflow runs natively on POSIX systems (Linux/macOS). If you are on **Windows**, it is strictly recommended to execute these steps inside **WSL2 (Windows Subsystem for Linux)**.

### 2. Repository Cloning & Dependency Installation

Execute the following commands sequentially in your terminal to isolate the project dependencies:

```bash
# Clone the repository to your local machine
git clone https://github.com/yassinebamhamed/EcoMetrics
cd EcoMetrics

# Create an isolated Python virtual environment
python3 -m venv venv

# Activate the virtual environment
# On Linux/macOS:
source venv/bin/activate
# On Windows (Prompt):
venv\Scripts\activate.bat

# Upgrade pip and install all validated project dependencies
pip install --upgrade pip
pip install -r requirements.txt

# Run dbt models
cd dbt_project/climate_analysis
dbt run

# Trigger Airflow DAG
airflow dags trigger climate_pipeline

# Open the analytical notebook
jupyter notebook notebooks/climate_analysis.ipynb
```
## 📊 Interactive Data Visualization & Power BI Insights

The analytical and statistical outputs from the Python environment are fully translated into an interactive Power BI dashboard. Below is the granular breakdown of the specific visual assets, along with their empirical implications.

### 1. Global Temperature Anomalies vs Total Emissions (1950-Present)
* **Analytical Note:** This visualization tracks the historical co-trending relationship over a 75-year horizon. It visually establishes the strong positive linear association ($r = 0.91$) and demonstrates the widening variance and volatility in temperature anomalies as cumulative carbon production escalates.

![Global Temperature Anomalies vs Total Emissions](docs/images/Global%20Temperature%20Anomalies%20vs%20Total%20Emissions%20(1950-Present).PNG)

---

### 2. Global Average Renewable Share in Electricity (1987-Present)
* **Analytical Note:** This chart maps the baseline aggregate progress of clean energy integration worldwide. It exposes the structural transition zone around the turn of the millennium, highlighting the shift from late-1990s stagnation to accelerated modern penetration.

![Global Average Renewable Share in Electricity](docs/images/Global%20Average%20Renewable%20Share%20in%20Electricity%20(1987-Present).PNG)

---

### 3. Total Emissions by Country (since 1950)
* **Analytical Note:** This cross-sectional visualization highlights the equity gap and climate justice framework. It unmasks the highly right-skewed distribution of global carbon output, identifying the specific "Giant Emitters" that hold disproportionate historical responsibility.

![Total Emissions by Country](docs/images/Total%20Emissions%20by%20Country%20(since%201950).PNG)

---

### 4. Average Temperature Anomaly by Country (since 1950)
* **Analytical Note:** Captures the localized physical brunt of climate change across different economic cohorts. It contrasts the continuous baseline warming distributions, demonstrating that developing regions often bear a precarious baseline impact despite lower emissions.

![Average Temperature Anomaly by Country](docs/images/Average%20Temperature%20Anomaly%20by%20Country%20(since%201950).PNG)

---

### 5. Average Renewable Share in Electricity by Country (since 1987)
* **Analytical Note:** This visual audits the performance and adoption velocity of individual nations, profiling the dynamically isolated cohort of green transition "Leaders" who exceed the global clean energy mean.

![Average Renewable Share in Electricity by Country](docs/images/Average%20Renewable%20Share%20in%20Electricity%20by%20Country%20(since%201987).PNG)

---

### 6. Country Metrics Map (Select Metric Below)
* **Analytical Note:** An interactive geospatial analytics layer designed for real-time geographic benchmarking. Users can dynamically switch views between total emissions, absolute temperature anomalies, and renewable grid shares to analyze regional patterns instantly.

![Country Metrics Map](docs/images/Country%20Metrics%20Map%20(Select%20Metric%20Below).PNG)