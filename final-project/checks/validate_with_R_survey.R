# Independent check of the notebook's survey estimates, using R's `survey` package (Lumley).
# Same records, same weights, same models as Final_Project_Burhan.ipynb.
#
# Run from the final-project folder:   Rscript checks/validate_with_R_survey.R
# Needs:  install.packages("survey")
# Output is saved in checks/R_survey_output.txt

suppressMessages(library(survey))
f <- read.csv("data/nhanes_2017_2018_design.csv", stringsAsFactors = FALSE)
f$in_analysis    <- f$in_analysis == "True"
f$sleep_group    <- relevel(factor(f$sleep_group), ref = "7 to 8")
f$activity_group <- relevel(factor(f$activity_group), ref = "Inactive (0 min)")
f$age_group      <- relevel(factor(f$age_group), ref = "20-39")
f$sex            <- relevel(factor(f$sex), ref = "Male")

# Full design: all 9,254 sampled people keep their stratum and PSU.
# People who were only interviewed have an exam weight of 0.
des <- svydesign(ids = ~SDMVPSU, strata = ~SDMVSTRA, weights = ~weight, nest = TRUE, data = f)
cat("Design degrees of freedom (PSUs - strata):", degf(des), "\n")

# Subpopulation (domain) analysis: subset the DESIGN, not the data frame.
cc <- subset(des, in_analysis)
cat("People in the analysis:", sum(f$in_analysis), "\n")

cat("\n[1] Mean BMI by sleep group, 95% CI with df = 15\n")
m1 <- svyby(~bmi, ~sleep_group, cc, svymean)
print(cbind(m1, confint(m1, df = degf(des))))

cat("\n[2] Percent with obesity by activity group, 95% CI with df = 15\n")
m2 <- svyby(~obese, ~activity_group, cc, svymean)
print(round(100 * cbind(mean = m2$obese, se = SE(m2), confint(m2, df = degf(des))), 2))

show_model <- function(m) {
  ci15 <- confint(m, ddf = degf(des)); cid <- confint(m)
  print(round(cbind(coef = coef(m), se = SE(m), OR = exp(coef(m)),
                    low_df15 = exp(ci15[, 1]), high_df15 = exp(ci15[, 2]),
                    low_Rdefault = exp(cid[, 1]), high_Rdefault = exp(cid[, 2])), 4))
  cat("R's default residual df for this model:", m$df.residual, "\n")
}

cat("\n[3] Model A: obesity ~ sleep + activity + age + sex\n")
mA <- svyglm(obese ~ sleep_group + activity_group + age_group + sex, design = cc, family = quasibinomial())
show_model(mA)
print(regTermTest(mA, ~sleep_group, df = degf(des)))
print(regTermTest(mA, ~activity_group, df = degf(des)))

cat("\n[4] Model B: diabetes-range HbA1c ~ BMI group + sleep + activity + age + sex (underweight left out)\n")
dd <- subset(des, in_analysis & bmi_group != "Underweight")
dd <- update(dd, bmi3 = relevel(factor(as.character(bmi_group)), ref = "Healthy weight"))
mB <- svyglm(diabetes_range ~ bmi3 + sleep_group + activity_group + age_group + sex, design = dd, family = quasibinomial())
show_model(mB)

cat("\n[5] BMI per extra hour of sleep (linear), 95% CI with df = 15\n")
l0 <- svyglm(bmi ~ sleep_hours, design = cc)
l1 <- svyglm(bmi ~ sleep_hours + activity_group + age_group + sex, design = cc)
print(round(rbind(unadjusted = c(coef(l0)[2], se = SE(l0)[2], confint(l0, ddf = 15)[2, ]),
                  adjusted   = c(coef(l1)[2], se = SE(l1)[2], confint(l1, ddf = 15)[2, ])), 4))

cat("\n[6] Healthy weight, age 20-39: share with diabetes-range HbA1c (only 3 cases), Korn-Graubard interval\n")
cell <- subset(dd, bmi3 == "Healthy weight" & age_group == "20-39")
print(svyciprop(~I(diabetes_range == 1), cell, method = "beta"))
