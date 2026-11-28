# 🌍 Green IT Optimization Analysis: Carbon-Aware Data Center Workload Scheduling

[![IBM SkillsBuild](https://shields.io)](https://skillsbuild.org)
[![Python](https://shields.io)](https://python.org)
[![SQL](https://shields.io)](#)
[![Power BI](https://shields.io)](https://microsoft.com)

> **An end-to-end enterprise data analytics project proving that data centers can cut carbon emissions by 17.88% and eliminate 185.37 kWh of idle server electricity waste with $0 hardware investment—simply by retiring "zombie" servers and time-shifting flexible computing workloads into peak solar hours.**

---

## 📋 Table of Contents
1. [Executive Summary & Business Problem](#-executive-summary--business-problem)
2. [Industry Research & IBM Alignment](#-industry-research--ibm-alignment)
3. [End-to-End Architecture & 4-Tool Pipeline](#-end-to-end-architecture--4-tool-pipeline)
4. [Data Model & Core Engineering Formulas](#-data-model--core-engineering-formulas)
5. [Key Analytical Findings & Impact](#-key-analytical-findings--impact)
6. [Interactive Power BI Dashboard](#-interactive-power-bi-dashboard)
7. [Repository Structure](#-repository-structure)
8. [Future Scope: Real-Time Orchestration](#-future-scope-real-time-orchestration)

---

## 🎯 Executive Summary & Business Problem

Modern data centers run thousands of servers 24/7/365 to power banking apps, cloud storage, and AI workloads. While hardware upgrades (such as liquid cooling or captive solar farms) require millions of dollars in capital expenditure (CAPEX) and years to deploy, massive emissions are caused daily by **poor software scheduling**:

* **The Timing Mismatch (Coal-Heavy Night Hours):** Data centers routinely execute heavy, non-urgent background jobs—such as AI model training, data warehousing, and nightly backups—between **6:00 PM and 6:00 AM**. During these hours, solar power drops to zero and regional power grids rely heavily on coal generation.
* **Idle "Zombie" Server Waste:** Servers running below **15% CPU utilization** continue drawing substantial baseline electricity and cooling overhead while performing virtually zero useful business work.
* **The Objective:** Audit server telemetry alongside hourly power-grid generation data to quantify electricity waste, isolate coal vs. solar consumption, and model a **zero-CAPEX software optimization strategy** that protects urgent user Service Level Agreements (SLAs).

---

## 🔬 Industry Research & IBM Alignment

### 1. Real-World Infrastructure Context (India & Global Hubs)
* Rapid cloud and AI expansion across major hubs like **Hyderabad, Mumbai, and Chennai** has sharply increased continuous power demand.
* Because data centers draw electricity directly from regional grids (such as India's Southern Grid, where coal supplies ~70%+ of baseline power), **when** a computing task runs directly determines its carbon footprint—even if the exact same amount of electricity (`kWh`) is consumed.

### 2. Alignment with IBM Enterprise Sustainability Solutions
This analytics workflow mirrors the exact methodology behind IBM's sustainability and hybrid cloud portfolio:
* **IBM Envizi:** Automates enterprise energy accounting and Scope 2 carbon tracking across facilities.
* **IBM Turbonomic:** Continuously analyzes application resource telemetry to right-size over-provisioned servers and eliminate idle infrastructure waste.
* **Red Hat OpenShift / Kubernetes:** Uses workload priority classes (`Urgent` vs. `Flexible Batch`) to orchestrate container execution safely without violating customer SLAs.

---

## 🏗️ End-to-End Architecture & 4-Tool Pipeline

Rather than relying on a single spreadsheet, this project implements a production-style **4-stage data analytics pipeline**:

```text
+-------------------+      +-----------------------+      +---------------------+      +-----------------------+

|  1. EXCEL AUDIT   | ---> |   2. PYTHON ETL &     | ---> |  3. SQL WAREHOUSE   | ---> |  4. POWER BI & DAX    |
|  Raw Data Profile |      |   SIMULATION ENGINE   |      |  Star Schema & KPIs |      |  Executive Story      |
+-------------------+      +-----------------------+      +---------------------+      +-----------------------+
 • Missing value scan       • Outlier imputation           • fact_server_sust.     • 2-Page Interactive BI
 • Sensor anomaly check     • Feature engineering          • dim_hourly_grid       • Custom DAX measures
 • Pivot sanity checks      • What-If time-shift model     • CASE WHEN auditing    • Waterfall CO2 bridge
```

| Stage | Tool | Key Responsibilities & Technical Skills Demonstrated |
| :--- | :--- | :--- |
| **1. Data Quality Audit** | **Microsoft Excel** | Initial profiling of raw server telemetry and hourly electricity generation logs using `COUNTBLANK`, conditional formatting to flag sensor anomalies, and exploratory Pivot Tables. |
| **2. Cleaning & Modeling** | **Python (`Pandas`, `NumPy`, `SciPy`)** | Imputed missing utilization/power readings, standardized hourly join keys, engineered energy and emission columns, and simulated carbon-aware workload time-shifting. |
| **3. Data Warehousing** | **SQL (`SQLite` / `PostgreSQL`)** | Structured data into a Star Schema (`fact_server_sustainability` & `dim_hourly_grid_profile`), executing `INNER JOIN`, `GROUP BY`, and `CASE WHEN` queries to flag zombie servers and peak coal windows. |
| **4. Business Intelligence** | **Power BI & DAX** | Designed a two-page executive dashboard featuring custom DAX measures, chronological time-period grouping, workload slicers, and a **Carbon Reduction Waterfall Bridge**. |

---

## 📐 Data Model & Core Engineering Formulas

### Star Schema Design
* **Fact Table (`fact_server_sustainability`):** Granular server telemetry including `Hour`, `Time Period`, `Workload_Type` (`Urgent Live Traffic`, `Flexible Batch`, `Zombie / Idle`), `CPU_Utilization`, `Temperature`, `Energy_kWh`, `Baseline_CO2_kg`, and `Optimized_CO2_kg`.
* **Dimension Table (`dim_hourly_grid_profile`):** Hourly regional power-grid mix tracking `Renewable_Pct`, `Carbon_Intensity_gCO2_kWh`, and coal vs. solar generation shares.

### Key Analytical & DAX Formulas
* **Total Electricity Used (`kWh`):** `SUM(fact_server_sustainability[Energy_kWh])`
* **Solar & Renewable Energy Used (`kWh`):** `SUMX(fact_server_sustainability, [Energy_kWh] * ([Renewable_Pct] / 100))`
* **Coal & Fossil Energy Used (`kWh`):** `[Total Electricity Used (kWh)] - [Solar Energy Used (kWh)]`
* **Wasted Electricity (`kWh`):** Electricity consumed by servers flagged as `Zombie / Idle` (`CPU < 15%`)
* **Carbon-Aware Time-Shifting:** Shifting `Flexible Batch` workloads out of **Evening (`6 PM–12 AM`)** and **Night (`12 AM–6 AM`)** coal peaks into the **Afternoon Solar Window (`12 PM–6 PM`)**.

---

## 📊 Key Analytical Findings & Impact

| Operational Metric | Baseline (Before) | Post-Optimization (After) | Net Impact |
| :--- | :---: | :---: | :--- |
| **Total Electricity Used** | `1,750.00 kWh` | `1,564.63 kWh` | **`-185.37 kWh`** *(10.6% waste eliminated)* |
| **Coal Energy Consumed** | `1,149.06 kWh` | `888.76 kWh` | **`-260.30 kWh`** *(-22.7% coal reliance)* |
| **Solar Energy Utilized** | `600.94 kWh` | `675.87 kWh` | **`+12.5%`** cleaner energy share |
| **Total Carbon Footprint** | `551.96 kg CO₂` | `453.25 kg CO₂` | **`-98.71 kg CO₂ (-17.88% reduction)`** |
| **Operational Cost Savings** | `$206.26` | `$153.52` | **`$52.74 saved`** *(Zero CAPEX required)* |
| **Urgent Live Traffic SLA** | `199.0 kg CO₂` | `199.0 kg CO₂` | **`0% disruption`** *(100% real-time execution)* |

### Core Insights for Leadership
1. **Eliminating Idle Servers Delivers Immediate Wins:** Retiring or hibernating `Zombie / Idle` servers immediately recovers **185.37 kWh** of wasted electricity and eliminates **46.94 kg CO₂**.
2. **Time-Shifting Cuts Coal Reliance Without Touching Live Apps:** Moving `Flexible Batch` jobs into midday solar hours eliminates **51.77 kg CO₂** while keeping `Urgent Live Traffic` completely untouched.

---

## 🖥️ Interactive Power BI Dashboard

### Page 1: The Problem — Energy Mix & Waste Audit
Audits total electricity consumption (`1.75K kWh`), isolates **Solar (`600.94 kWh`) vs. Coal (`1.15K kWh`)** usage across four 6-hour time blocks, identifies **185.37 kWh** of zombie server waste, and maps server thermal risk.

![The Problem Dashboard] <img width="442" height="272" alt="image" src="https://github.com/user-attachments/assets/c21f6111-675d-441e-9dc5-efe2462c23ac" />



### Page 2: The Solution — Carbon-Aware Optimization & Savings
Quantifies post-optimization performance (`888.76 kWh` coal used, `17.88%` total CO₂ reduction), visualizes the **Carbon Reduction Waterfall Bridge**, and compares Before vs. After coal consumption across every time block.

![The Solution Dashboard]<img width="443" height="271" alt="image" src="https://github.com/user-attachments/assets/7655f395-9d8e-49a9-a39f-d1b4bf1e53ad" />


---

## 📁 Repository Structure

```text
Green-IT-Optimization-Analysis/
├── README.md                          # Complete project documentation & findings
├── dashboard/
│   └── Green_IT_Optimization.pbix     # Interactive Power BI report file
├── images/
│   ├── page1_problem.png              # Screenshot of Page 1 (Energy & Waste Audit)
│   └── page2_solution.png             # Screenshot of Page 2 (Optimization & Savings)
├── scripts/
│   ├── data_cleaning_and_model.py     # Python ETL, feature engineering & simulation
│   └── green_it_analysis.sql          # SQL schema joins & zombie server audit queries
└── data/
    └── sample_telemetry_grid.csv      # Cleaned sample dataset for reproducibility
```

---

## 🚀 Future Scope: Real-Time Orchestration

