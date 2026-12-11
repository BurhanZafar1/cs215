# Final Project: Sleep, Exercise, Weight and Blood Sugar in U.S. Adults

**Burhan Zafar (individual project) · CS/Math 215 (Intro to Data Science), Whitman College · Fall 2026**

How are sleep, physical activity, body weight and blood sugar connected in U.S. adults? I used the CDC's NHANES 2017–2018 survey (4,797 adults after cleaning) to find out.

- **Project page (general audience):** https://burhanzafar1.github.io/cs215/final-project/
- **Notebook (full analysis):** [`Final_Project_Burhan.ipynb`](Final_Project_Burhan.ipynb)
- **Run it in Colab:** https://colab.research.google.com/github/BurhanZafar1/cs215/blob/main/final-project/Final_Project_Burhan.ipynb

## Questions

1. Does BMI change for adults who sleep different amounts?
2. How does the BMI distribution differ between activity levels?
3. How does HbA1c (blood sugar) differ across BMI categories and age groups?
4. With sleep, activity, age and sex in one model, how does each relate to obesity and to diabetes-range HbA1c?

## Main findings

All results are for U.S. adults aged 20+ in 2017–2018, are cross-sectional (associations, not causes), and use the survey weights and design.

- **Activity:** very active adults (300+ active minutes a week) had 23% lower odds of obesity than inactive adults (0 minutes) of the same age group, sex and sleep group (odds ratio 0.77, 95% CI 0.65 to 0.91).
- **Sleep:** average BMI was about 0.3 points lower per extra hour of sleep (95% CI −0.48 to −0.10). The share with obesity did not clearly differ across sleep groups (under 6 vs. 7–8 hours: odds ratio 1.13, 95% CI 0.74 to 1.72).
- **Blood sugar:** diabetes-range HbA1c (6.5%+) was more common in older age groups within each BMI group, and in higher BMI groups within each age group (ages 40–59: 4.4% at a healthy weight vs. 17.5% with obesity).

## New techniques for this project

| | Survey weights and design-based error bars | Logistic regression |
|---|---|---|
| Where it is in the notebook | Section 3: `design_variance()`, `svy_mean()`, `svy_model()` | Section 7: `svy_model(..., kind="logistic")`, `odds_table()`, the forest plot |
| Resource | CDC NHANES tutorials on [weighting](https://wwwn.cdc.gov/nchs/nhanes/tutorials/weighting.aspx) and [variance estimation](https://wwwn.cdc.gov/nchs/nhanes/tutorials/varianceestimation.aspx) | [statsmodels GLM docs](https://www.statsmodels.org/stable/glm.html) |
| What it made possible | Estimates for U.S. adults, not just the sample (diabetes-range HbA1c is 14.8% unweighted, 10.2% weighted), with intervals that respect strata and sampling units | Comparing activity groups at the same age group, sex and sleep group (23% lower odds of obesity for very active vs. inactive adults) |

## How the results were checked

- **Merges:** person ID present and unique in every file; every merge declared one-to-one.
- **Sample:** 9,254 people → 5,569 adults → 5,265 examined → 5,210 not recorded as pregnant → 4,797 with BMI, sleep, activity and HbA1c.
- **Activity score:** assertions on real cases (an explicit "no" is 0; an incomplete answer is missing, never a partial score) and on the group boundaries.
- **Published benchmark:** following the CDC's rule reproduces all five obesity numbers in [NCHS Data Brief 360](https://www.cdc.gov/nchs/products/databriefs/db360.htm) (40.0%, 44.8%, 42.8% by age; 42.5% crude; 42.4% age-adjusted).
- **Error bars:** Taylor linearization with strata and PSUs, 15 design degrees of freedom, analysis sample treated as a subpopulation. Checked against R's `survey` package: see [`checks/`](checks/).

## What's in this folder

| Path | What it is |
|---|---|
| `Final_Project_Burhan.ipynb` | The full analysis: narrative, code, checks, charts, limitations, reflection and resources |
| `index.md` | Source for the project web page |
| `data/DEMO_J.xpt`, `BMX_J.xpt`, `SLQ_J.xpt`, `PAQ_J.xpt`, `GHB_J.xpt` | Raw NHANES 2017–2018 files, exactly as downloaded from the CDC |
| `data/nhanes_2017_2018_clean.csv` | The cleaned dataset the notebook produces: one row per adult in the analysis (4,797) |
| `data/nhanes_2017_2018_design.csv` | All 9,254 sampled people with survey design columns and an `in_analysis` flag (used by the R check) |
| `checks/validate_with_R_survey.R` | R script that re-estimates the main results with the `survey` package |
| `checks/R_survey_output.txt` | The output of that script |
| `figures/` | Every chart from the notebook as a PNG |

## How to reproduce it

**Easiest:** open the Colab link above and click *Runtime → Run all*. The notebook downloads the raw files from this repo by itself. Nothing to upload.

**On your own computer:**
```
git clone https://github.com/BurhanZafar1/cs215.git
cd cs215/final-project
pip install pandas numpy scipy matplotlib seaborn statsmodels patsy requests jupyter
jupyter notebook Final_Project_Burhan.ipynb
```
The notebook reads the five raw files in `data/`, merges and cleans them, and re-creates both CSVs and every figure.

**The R check (optional):** with R and the `survey` package installed, run `Rscript checks/validate_with_R_survey.R` from this folder.

## Data source

CDC National Center for Health Statistics, [National Health and Nutrition Examination Survey, 2017–2018](https://wwwn.cdc.gov/nchs/nhanes/continuousnhanes/default.aspx?BeginYear=2017). The data is public and de-identified. The raw files come from `https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles/`.

## Columns in the cleaned dataset

| Column | Meaning | From NHANES variable |
|---|---|---|
| `SEQN` | Person ID | `SEQN` |
| `age`, `age_group` | Age in years (80 = 80 or older); 20-39, 40-59, 60+ | `RIDAGEYR` |
| `sex` | Male / Female | `RIAGENDR` |
| `race_ethnicity` | Race and Hispanic origin | `RIDRETH3` |
| `bmi`, `bmi_group`, `obese` | Body mass index; CDC category; 1 if BMI is 30 or more | `BMXBMI` |
| `sleep_weekday`, `sleep_weekend` | Usual hours of sleep | `SLD012`, `SLD013` |
| `sleep_hours`, `sleep_group` | (5 × weekday + 2 × weekend) ÷ 7; grouped | calculated |
| `active_minutes`, `activity_group` | Moderate-equivalent minutes of activity per week (vigorous minutes count double); grouped | calculated from `PAQ605`–`PAD675` |
| `hba1c`, `diabetes_range` | Glycohemoglobin (%); 1 if 6.5 or higher | `LBXGH` |
| `weight` | Two-year exam survey weight | `WTMEC2YR` |
| `SDMVPSU`, `SDMVSTRA` | Survey design variables (sampling unit and stratum) | same |

## Credits

I chose the topic, data and questions. Claude (AI) wrote most of the code, ran the analysis, audited it against the raw files, and drafted the text. The full resource list and AI-use statement are in the last section of the notebook.
