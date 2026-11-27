# Bellabeat Smart Device Usage & Growth Strategy Capstone

## 📊 Project Overview
An end-to-end capstone analysis of smart fitness tracker usage data using **Google BigQuery SQL** and **Google Data Studio** to uncover consumer activity, sleep, and engagement patterns for **Bellabeat**.

🔗 **[View Interactive Data Studio Dashboard](https://datastudio.google.com/reporting/0a951c1a-003e-48ff-a15f-7412cbe2b322)**

<img width="1201" height="816" alt="image" src="https://github.com/user-attachments/assets/92696d45-46bf-4a1b-b8af-a8b0282a2428" />


---

## 🎯 Business Task & Data Processing
* **Goal:** Analyze daily step, calorie, sedentary, and sleep logs to inform Bellabeat's app engagement and product marketing strategy.
* **Data Cleaning (BigQuery SQL):** Audited sample sizes across tables (33 activity users vs. 24 sleep users), deduplicated `sleep_day` records, excluded non-wear days (`TotalSteps = 0`), parsed AM/PM string timestamps into standard `DATE` format, and joined activity and sleep logs via `LEFT JOIN`.

---

## 💡 Key Insights & Strategic Recommendations
1. **High Sedentary Baseline:** Users average over 16 hours of sedentary time per day, creating a strong opportunity for **in-app movement nudges** and micro-goal streaks.
2. **Weekend Drop-Offs:** Step counts peak mid-week and Saturday before dropping on Sundays—ideal for **Sunday wellness & sleep-hygiene campaigns**.
3. **Sleep Tracking Gap:** Roughly 27% of active tracker users did not log sleep data; Bellabeat can differentiate its **screen-free Leaf tracker** around comfortable overnight wear.
