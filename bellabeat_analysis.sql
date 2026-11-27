-- ============================================================================
-- PROJECT: Bellabeat Smart Device Usage & Marketing Strategy Capstone
-- AUTHOR: Diaunsee Young
-- TOOL: Google BigQuery (Standard SQL)
-- ============================================================================

-- 1. DATA QUALITY & SAMPLE SIZE AUDIT (PROCESS)
-- Purpose: Check unique users, total rows, and date ranges across activity and sleep logs.
SELECT
    'Daily Activity' AS dataset,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Id) AS unique_users,
    MIN(ActivityDate) AS start_date,
    MAX(ActivityDate) AS end_date
FROM `diaunsee-young-portfolio.bellabeat_capstone.daily_activity`
UNION ALL
SELECT
    'Sleep Day' AS dataset,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Id) AS unique_users,
    MIN(PARSE_DATE('%m/%d/%Y', SPLIT(SleepDay, ' ')[OFFSET(0)])) AS start_date,
    MAX(PARSE_DATE('%m/%d/%Y', SPLIT(SleepDay, ' ')[OFFSET(0)])) AS end_date
FROM `diaunsee-young-portfolio.bellabeat_capstone.sleep_day`;


-- 2. USER ACTIVITY TIER SEGMENTATION (ANALYZE)
-- Purpose: Classify users into CDC activity levels based on average daily steps.
WITH user_averages AS (
    SELECT
        Id,
        ROUND(AVG(TotalSteps), 0) AS avg_daily_steps,
        ROUND(AVG(Calories), 0) AS avg_daily_calories,
        ROUND(AVG(SedentaryMinutes) / 60, 1) AS avg_sedentary_hours
    FROM `diaunsee-young-portfolio.bellabeat_capstone.daily_activity`
    WHERE TotalSteps > 0 -- Exclude non-wear days
    GROUP BY Id
)
SELECT
    CASE
        WHEN avg_daily_steps < 5000 THEN '1. Sedentary (<5k steps)'
        WHEN avg_daily_steps BETWEEN 5000 AND 7499 THEN '2. Lightly Active (5k-7.4k)'
        WHEN avg_daily_steps BETWEEN 7500 AND 9999 THEN '3. Fairly Active (7.5k-9.9k)'
        ELSE '4. Very Active (10k+ steps)'
    END AS activity_tier,
    COUNT(Id) AS user_count,
    ROUND(AVG(avg_daily_steps), 0) AS tier_avg_steps,
    ROUND(AVG(avg_sedentary_hours), 1) AS tier_avg_sedentary_hrs
FROM user_averages
GROUP BY activity_tier
ORDER BY activity_tier;


-- 3. MASTER CLEANED TABLE FOR DATA STUDIO VISUALIZATION (SHARE)
-- Purpose: Deduplicate sleep logs, standardize dates, and JOIN activity + sleep tables.
WITH clean_sleep AS (
    SELECT DISTINCT
        Id,
        PARSE_DATE('%m/%d/%Y', SPLIT(SleepDay, ' ')[OFFSET(0)]) AS sleep_date,
        TotalMinuteAsleep,
        TotalTimeInBed,
        ROUND(SAFE_DIVIDE(TotalMinuteAsleep, TotalTimeInBed) * 100, 1) AS sleep_efficiency_pct
    FROM `diaunsee-young-portfolio.bellabeat_capstone.sleep_day`
)
SELECT
    a.Id AS user_id,
    a.ActivityDate AS activity_date,
    FORMAT_DATE('%A', a.ActivityDate) AS day_of_week,
    EXTRACT(DAYOFWEEK FROM a.ActivityDate) AS day_num,
    a.TotalSteps AS total_steps,
    a.TotalDistance AS total_distance,
    a.VeryActiveMinutes AS very_active_mins,
    a.FairlyActiveMinutes AS fairly_active_mins,
    a.LightlyActiveMinutes AS lightly_active_mins,
    a.SedentaryMinutes AS sedentary_mins,
    a.Calories AS calories,
    s.TotalMinuteAsleep AS minutes_asleep,
    s.TotalTimeInBed AS minutes_in_bed,
    s.sleep_efficiency_pct
FROM `diaunsee-young-portfolio.bellabeat_capstone.daily_activity` a
LEFT JOIN clean_sleep s
    ON a.Id = s.Id
    AND a.ActivityDate = s.sleep_date
WHERE a.TotalSteps > 0;
