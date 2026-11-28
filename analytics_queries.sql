-- Query 1: Executive Sustainability & Cost KPIs
SELECT 
            ROUND(SUM(Energy_kWh), 2) AS baseline_kwh,
            ROUND(SUM(Optimized_Energy_kWh), 2) AS optimized_kwh,
            ROUND(SUM(Baseline_CO2_kg), 2) AS baseline_co2_kg,
            ROUND(SUM(Optimized_CO2_kg), 2) AS optimized_co2_kg,
            ROUND(SUM(Baseline_CO2_kg - Optimized_CO2_kg), 2) AS total_co2_saved_kg,
            ROUND((1 - SUM(Optimized_CO2_kg) / SUM(Baseline_CO2_kg)) * 100, 2) AS co2_reduction_pct,
            ROUND(SUM(Baseline_Cost_USD - Optimized_Cost_USD), 2) AS total_cost_saved_usd
        FROM fact_server_sustainability;

-- Query 2: Savings Breakdown by Workload Category
SELECT 
            Workload_Type,
            COUNT(*) AS server_snapshots,
            ROUND(AVG(cpu_utilization), 1) AS avg_cpu_pct,
            ROUND(SUM(Energy_kWh - Optimized_Energy_kWh), 2) AS energy_saved_kwh,
            ROUND(SUM(Baseline_CO2_kg - Optimized_CO2_kg), 2) AS co2_saved_kg,
            ROUND(SUM(Baseline_Cost_USD - Optimized_Cost_USD), 2) AS cost_saved_usd
        FROM fact_server_sustainability
        GROUP BY Workload_Type
        ORDER BY co2_saved_kg DESC;

-- Query 3: Top 5 Dirtiest Hours Running Flexible Batch Jobs (JOIN + Ranking)
SELECT 
            f.Hour,
            ROUND(g.Carbon_Intensity_gCO2_kWh, 1) AS grid_carbon_intensity,
            ROUND(g.Renewable_Pct, 1) AS renewable_share_pct,
            COUNT(*) AS shiftable_jobs,
            ROUND(SUM(f.Baseline_CO2_kg - f.Optimized_CO2_kg), 2) AS co2_saved_by_shifting_kg
        FROM fact_server_sustainability f
        JOIN dim_hourly_grid_profile g 
            ON f.Hour = g.Hour
        WHERE f.Workload_Type = 'Flexible Batch'
        GROUP BY f.Hour, g.Carbon_Intensity_gCO2_kWh, g.Renewable_Pct
        ORDER BY co2_saved_by_shifting_kg DESC
        LIMIT 5;

-- Query 4: Peak vs Off-Peak Tariff & Carbon Exposure (CASE WHEN + CTE)
WITH TariffBuckets AS (
            SELECT 
                CASE 
                    WHEN Hour BETWEEN 17 AND 21 THEN 'Peak Dirtiest (17:00-21:00)'
                    WHEN Hour BETWEEN 10 AND 15 THEN 'Solar Midday (10:00-15:00)'
                    ELSE 'Standard Hours'
                END AS Time_Window,
                Energy_kWh,
                Baseline_CO2_kg,
                Optimized_CO2_kg,
                Baseline_Cost_USD,
                Optimized_Cost_USD
            FROM fact_server_sustainability
        )
        SELECT 
            Time_Window,
            COUNT(*) AS total_snapshots,
            ROUND(SUM(Baseline_CO2_kg), 2) AS baseline_co2_kg,
            ROUND(SUM(Baseline_CO2_kg - Optimized_CO2_kg), 2) AS co2_saved_kg,
            ROUND(SUM(Baseline_Cost_USD - Optimized_Cost_USD), 2) AS cost_saved_usd
        FROM TariffBuckets
        GROUP BY Time_Window
        ORDER BY co2_saved_kg DESC;

-- Query 5: High-Temperature Thermal Risk Audit (> 75°C)
SELECT 
            Workload_Type,
            COUNT(*) AS overheating_servers,
            ROUND(AVG(temperature), 1) AS avg_temp_celsius,
            ROUND(AVG(power_consumption), 1) AS avg_watts,
            ROUND(SUM(Baseline_CO2_kg), 2) AS co2_emitted_kg
        FROM fact_server_sustainability
        WHERE temperature > 75
        GROUP BY Workload_Type
        ORDER BY overheating_servers DESC;

