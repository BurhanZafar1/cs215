# Final Project: Sleep, Exercise, Weight and Blood Sugar in U.S. Adults

**Burhan Zafar · CS/Math 215 (Intro to Data Science), Whitman College · Fall 2026**

How are sleep, physical activity, body weight and blood sugar connected in U.S. adults? I used the CDC's NHANES 2017–2018 survey (4,797 adults after cleaning) to find out.

- **Project page (general audience):** https://burhanzafar1.github.io/cs215/final-project/
- **Notebook (full analysis):** [`Final_Project_Burhan.ipynb`](Final_Project_Burhan.ipynb)
- **Run it in Colab:** https://colab.research.google.com/github/BurhanZafar1/cs215/blob/main/final-project/Final_Project_Burhan.ipynb

## Questions

1. Does BMI change for adults who sleep different amounts?
2. How does the BMI distribution differ between activity levels?
3. How does HbA1c (blood sugar) change across BMI categories and age groups?
4. Looking at sleep, activity, age and sex together, which ones still matter for obesity and for high blood sugar?

## Main findings

- Shorter sleepers have a slightly higher BMI (30.9 for under 6 hours vs. 29.2 for 9+), but the link is weak and disappears after accounting for age, sex and activity.
- Very active adults (300+ active minutes a week) are less likely to have obesity than inactive adults (40% vs. 47%), and this holds up in the model (23% lower odds at the same age, sex and sleep).
- Blood sugar rises with both BMI and age, and age is the stronger one. 24.8% of adults 60+ with obesity have an HbA1c in the diabetes range, compared to 0.4% of healthy-weight adults under 40.
- These are associations from one point in time, not proof of cause and effect.

## New techniques for this project

| | Survey weights | Logistic regression |
|---|---|---|
| Where it is in the notebook | Section 3: `weighted_mean()` and `weighted_summary()`, used in Questions 1–3 | Section 7: `odds_ratios()` and the forest plot |
| Resource | [CDC NHANES weighting tutorial](https://wwwn.cdc.gov/nchs/nhanes/tutorials/weighting.aspx) | [statsmodels GLM docs](https://www.statsmodels.org/stable/glm.html) |
| What it added | Diabetes-range blood sugar is 14.8% in the raw sample but 10.2% weighted; weighted obesity (42.6%) matches the CDC's 42.4% | Showed the sleep pattern does not hold up after adjusting, while being very active does (23% lower odds of obesity than inactive adults) |

## What's in this folder

| Path | What it is |
|---|---|
| `Final_Project_Burhan.ipynb` | The full analysis: narrative, code, charts, limitations, reflection and resources |
| `index.md` | Source for the project web page |
| `data/DEMO_J.xpt`, `BMX_J.xpt`, `SLQ_J.xpt`, `PAQ_J.xpt`, `GHB_J.xpt` | Raw NHANES 2017–2018 files, exactly as downloaded from the CDC |
| `data/nhanes_2017_2018_clean.csv` | The cleaned, merged dataset the notebook produces (one row per adult) |
| `figures/` | Every chart from the notebook as a PNG |

## How to reproduce it

**Easiest:** open the Colab link above and click *Runtime → Run all*. The notebook downloads the raw files from this repo by itself. Nothing to upload.

**On your own computer:**
```
git clone https://github.com/BurhanZafar1/cs215.git
cd cs215/final-project
pip install pandas numpy matplotlib seaborn statsmodels requests jupyter
jupyter notebook Final_Project_Burhan.ipynb
```
The notebook reads the five raw files in `data/`, merges and cleans them, and re-creates the cleaned CSV and every figure.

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
| `weight` | Exam survey weight | `WTMEC2YR` |
| `SDMVPSU`, `SDMVSTRA` | Survey design variables (sampling unit and stratum) | same |

## Credits

I chose the topic, data and questions. Claude (AI) wrote most of the code, ran the analysis and drafted the text. The full resource list and AI-use statement are in the last section of the notebook.
