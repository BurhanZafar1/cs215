# Checks

An independent check of the notebook's survey estimates, using R's [`survey`](https://cran.r-project.org/package=survey) package (version 4.2-1).

- `validate_with_R_survey.R` reads `data/nhanes_2017_2018_design.csv` (all 9,254 sampled people, with strata, PSUs, exam weights and an `in_analysis` flag) and re-estimates the main results as a subpopulation analysis.
- `R_survey_output.txt` is what it printed.

What matches the notebook (same records, same models):

| Result | Notebook | R `survey` |
|---|---|---|
| Mean BMI, under 6 hours of sleep, 95% CI | 29.57 to 32.31 | 29.57 to 32.31 |
| % with obesity, very active, 95% CI | 35.5 to 45.0 | 35.54 to 45.03 |
| Model A, very active vs. inactive: odds ratio (95% CI, df = 15) | 0.77 (0.65 to 0.91) | 0.7686 (0.6513 to 0.9071) |
| Model B, very active vs. inactive: odds ratio (95% CI, df = 15) | 0.62 (0.44 to 0.87) | 0.6166 (0.4365 to 0.8710) |
| BMI per extra hour of sleep (95% CI) | −0.29 (−0.48 to −0.10) | −0.2910 (−0.4797 to −0.1023) |

Two things to know when reading the R output:

- **Degrees of freedom.** The notebook uses the design degrees of freedom (30 PSUs − 15 strata = 15), which is the NHANES convention. R's default for model coefficients is stricter (15 + 1 − number of coefficients, so 5 for Model A and 3 for Model B). The script prints both. The Model A activity result holds under both. The Model B activity result does not (0.37 to 1.03 under R's default).
- **Joint tests.** `regTermTest` reports an unadjusted Wald F. The notebook reports the design-adjusted version. They lead to the same conclusions (sleep groups: p = 0.78 vs. 0.84; activity groups in Model A: p = 0.012 vs. 0.022).

To run it: from the `final-project` folder, `Rscript checks/validate_with_R_survey.R`.
