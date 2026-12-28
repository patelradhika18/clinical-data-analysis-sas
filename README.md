# clinical-data-analysis-sas
Statistical Analysis of Clinical Data using SAS
# Effect of Drug A on Fasting Sugar Levels Across Clinical Sites (SAS)

## Project Goal
To evaluate whether **Drug A** (High dose, Low dose, and Placebo) reduces fasting blood sugar levels (`Test_Score`) after 10 weeks across three clinical sites (`Site 1`, `Site 2`, and `Site 3`) using SAS 9.4. This project demonstrates an end-to-end clinical biostatistics pipeline including data ingestion, missing-value cleaning, relational merging, simple random sampling (n = 1,000), normality testing, and Two-Way ANOVA with Tukey's HSD post-hoc comparisons.

## Repository Files
- `term_project.sas` – Complete SAS 9.4 script covering data import, cleaning, sorting/merging, simple random sampling (`PROC SURVEYSELECT`), descriptive statistics (`PROC FREQ`, `PROC MEANS`, `PROC UNIVARIATE`), and Two-Way ANOVA (`PROC GLM`).
- `BINF5210_Project3_Presentation.pdf` – Executive slide deck summarizing study objectives, hypotheses, sampling workflow, statistical tables, and clinical conclusions.

## Key Outputs & Findings
- **Data Cleaning & Sampling (`DATA` step, `PROC SORT`, `MERGE`, `PROC SURVEYSELECT`):** Converted `'n/a'` / `'N/A'` string entries into SAS missing values, performed an inner join on `Patient_ID` across baseline and follow-up cohorts (N = 3,196), and selected a simple random sample of **n = 1,000** patients (seed `741546000`).
- **Descriptive Statistics (`PROC FREQ`, `PROC MEANS`):** Among 881 valid treatment records, **42.79%** (n = 377) received Placebo, **29.63%** (n = 261) received Low dose, and **27.58%** (n = 243) received High dose. Overall mean `Test_Score` was **99.62** (SD = 75.69; median = **77.42**).
- **Normality Assessment (`PROC UNIVARIATE`):** `Test_Score` exhibited right-skewness (`2.60`) and departed from normality (Shapiro-Wilk W = 0.7339, p < 0.0001).
- **Two-Way ANOVA & Post-Hoc Analysis (`PROC GLM`):**
  - The overall Two-Way ANOVA model was not statistically significant (F(8, 872) = 0.92, p = 0.5027, R² = 0.0083).
  - Main effects for **Drug Group** (p = 0.8273), **Clinical Site** (p = 0.5635), and the **Group × Site interaction** (p = 0.2091) were non-significant.
  - **Tukey's HSD** pairwise comparisons (alpha = 0.05) confirmed no statistically significant difference in fasting sugar levels between any treatment groups or clinical sites.
