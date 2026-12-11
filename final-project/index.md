---
title: Sleep, Exercise, Weight and Blood Sugar
---

# I checked the "sleep more, move more" advice against 4,797 Americans. The link to exercise was clearer than the link to sleep.

*By Burhan Zafar · CS/Math 215 Final Project · December 2026*

[← Back to home](../) · [Full analysis notebook](https://github.com/BurhanZafar1/cs215/blob/main/final-project/Final_Project_Burhan.ipynb) · [Code and data on GitHub](https://github.com/BurhanZafar1/cs215/tree/main/final-project)

---

Everyone has heard the advice: get enough sleep, stay active, keep your weight down. It gets repeated so often that it's easy to assume each piece shows up equally clearly in real life.

I wanted to see what it looks like in data. So I took a national health survey where thousands of Americans were weighed, measured and blood-tested by professionals, and asked a simple question: **how are sleep, exercise, weight and blood sugar connected?**

The short answer, for U.S. adults in 2017–2018:

- **Exercise:** very active adults had **23% lower odds of obesity** than inactive adults of the same age group and sex.
- **Sleep:** people who sleep more had a slightly lower average weight for their height, about 0.3 BMI points per extra hour. But the share with obesity wasn't clearly different between people who sleep a little and a lot.
- **Blood sugar:** diabetes-range HbA1c (a high result on a blood sugar test) was more common in older adults and in adults with a higher BMI, and each one showed up even when the other was held the same.

One warning before the details. This survey measured each person once. So everything here is about what *goes together*, not what *causes* what.

## The data: a survey that actually measures people

Most health surveys just ask people questions, and people are not great at reporting their own weight. The CDC's [National Health and Nutrition Examination Survey (NHANES)](https://www.cdc.gov/nchs/nhanes/) is different. The CDC runs it to track the health of the country. About 9,000 people every two years are interviewed at home, and most are then examined in a mobile clinic, where staff measure their height and weight and take blood.

I used the 2017–2018 survey, so everything here describes U.S. adults (age 20 and older) in those two years. I focused on four things for each person:

- **Sleep:** average hours per night (self-reported)
- **Activity:** minutes per week of moderate or hard physical activity, from work, getting around and exercise (self-reported)
- **BMI:** body mass index, from measured height and weight. A BMI of 30 or more counts as obesity.
- **HbA1c:** a blood test that reflects average blood sugar over about three months. A value of 6.5% or higher is in the diabetes range. I call this "diabetes-range HbA1c." It isn't the same as a diabetes diagnosis, because people who treat their diabetes well can test lower.

I kept adults who were examined, were not recorded as pregnant, and had all four measurements. That left **4,797 adults**.

### One catch: the survey is lopsided on purpose

NHANES deliberately includes extra people from some groups so that there are enough of them to study. That means the raw data doesn't look like the country.

![Bar chart comparing the share of each race and ethnicity group in the sample and in the US](figures/weights_matter.png)

White adults are 35% of the people in my data but 63% of U.S. adults. To fix this, every person in the survey comes with a **weight**: the number of Americans they stand for (anywhere from about 4,600 to 420,000). The percentages and averages on this page use those weights, so they describe U.S. adults and not just the people who happened to be surveyed. The uncertainty ranges also account for the way the survey picks areas first and people second.

**A check that this worked:** the CDC published obesity rates for the same years. When I followed their exact rules, I got all five of their numbers, including the main one, [42.4%](https://www.cdc.gov/nchs/products/databriefs/db360.htm).

## Finding 1: People who sleep more weigh slightly less, on average

![Two line charts: average BMI and percent with obesity by hours of sleep](figures/q1_sleep_bmi.png)

On the left, average BMI steps down as sleep goes up: **30.9** for adults who sleep under 6 hours a night, **29.2** for those who sleep 9 hours or more. Fitting a straight line through everyone, each extra hour of sleep goes with a BMI about **0.3 points lower** (the plausible range is 0.1 to 0.5). The gap between the two ends is about 11 or 12 pounds for someone who is 5'7".

So the trend is real, but it's small. The vertical bars show how uncertain each point is, and they overlap a lot.

The right-hand chart is where it gets less clear. The share of adults with obesity goes from 46% to 41%, but the bars are so wide that I can't say those groups really differ. More on that in Finding 4.

## Finding 2: Very active people are less likely to have obesity

Health guidelines recommend at least 150 minutes of moderate activity a week. I split adults into four groups based on that.

![Violin plot of BMI by activity level, and bar chart of obesity rate by activity level](figures/q2_activity_bmi.png)

The left chart shows the full range of BMIs among the people surveyed in each group (wider means more people at that BMI; this one is not weighted). The right chart shows the obesity rate, weighted to represent U.S. adults.

- **47%** of inactive adults (zero active minutes a week) have obesity.
- Doing a little activity, but less than the guideline, makes no visible difference (48%).
- For adults who do at least double the guideline (300+ minutes), it's **40%**.

Notice how much the shapes on the left overlap, though. There are very active people with high BMIs and inactive people with low ones. Activity goes with different odds. It doesn't decide anyone's weight.

Also, about **1 in 5 U.S. adults report no activity at all** in a typical week, counting work, walking and exercise together.

## Finding 3: Diabetes-range HbA1c is more common with age and with weight

![Heatmaps of average HbA1c and percent with diabetes-range HbA1c by BMI group and age group](figures/q3_hba1c_heatmap.png)

Each box is a group of adults. The right-hand chart shows what percent of them have diabetes-range HbA1c.

It's tempting to compare the two corners: 0.4% for young, healthy-weight adults and 24.8% for older adults with obesity. But those two groups differ in *both* age and weight, so that comparison can't tell you about either one. It's more useful to change one thing at a time:

- **Same age, different weight.** Among adults 40–59, it's **4.4%** at a healthy weight and **17.5%** with obesity. Among adults 60 and older, it's 10.0% and 24.8%.
- **Same weight, different age.** Among adults with obesity, it's **3.4%** at ages 20–39, 17.5% at 40–59, and 24.8% at 60 and older.

So both matter, each on its own.

One caution: the 0.4% in the top-left corner is based on just **3 people out of 433**. That's too few to trust as a precise number. All it really says is that diabetes-range HbA1c is rare in young adults at a healthy weight.

## Finding 4: Comparing like with like

There's a problem with the charts above. The groups differ in more than one way. Very active adults are 9 years younger on average than inactive adults (45 vs. 54), and more of them are men. So is it the activity that goes with lower weight, or just being younger?

To separate these, I used a method called **logistic regression**. It looks at several factors at once and compares people who are in the same age group, sex and sleep group and differ only in, say, how active they are.

![Forest plot of odds ratios for obesity and for diabetes-range HbA1c](figures/q4_odds_ratios.png)

**How to read this:** each dot compares one group to a baseline group: someone who sleeps 7–8 hours, is inactive, is 20–39 and male (and, in the right-hand chart, a healthy weight). A dot on the dashed line means the same odds as the baseline. Left means lower odds, right means higher odds. The line through each dot is the range of plausible values. **Red means the whole range is on one side. Gray means the range includes "no difference."**

**For obesity (left):**
- Being very active (300 or more active minutes a week) is the only red line: **23% lower odds** of obesity than inactive adults. The plausible range is 9% to 35% lower. This barely changed from the simple comparison, so it wasn't just an age effect.
- Every sleep group is gray. For example, adults who sleep under 6 hours have 13% higher odds than those who sleep 7–8 hours, but the plausible range runs from 26% lower to 72% higher. That's too wide to call. This was true before accounting for age, sex and activity too, so it isn't that sleep "got explained away." The survey just can't tell.

How can sleep show a trend in Finding 1 and nothing here? Because they're different questions. A small shift in *average* BMI moves only a few people across the line into obesity, and a yes/no measure is a blunter tool.

**For diabetes-range HbA1c (right):**
- Older age groups and higher BMI groups have clearly higher odds, each with the other held the same. That matches Finding 3.
- Very active adults have **38% lower odds** than inactive adults in the same weight group. I'm less sure about this one. Under a stricter version of the statistical test, its range includes "no difference," so I'd call it suggestive.

**A note on "odds."** Odds aren't the same as chances. If 47 out of 100 people have obesity, the chance is 47%, but the odds are 47 to 53. "23% lower odds" does not mean 23 fewer people out of 100. In this data it lines up with the 47% vs. 40% in Finding 2.

## What this does and doesn't mean

This doesn't prove that exercise *causes* lower weight, or that sleep is unimportant. The survey is a snapshot of each person at one moment, so I can't tell what came first. Having a higher weight can make it harder to exercise. Poor sleep can be caused by weight-related problems like sleep apnea. And I didn't look at diet, income or medications, which all matter.

A few other things to keep in mind:

- Sleep and activity are **self-reported**, and people tend to round up. A few people reported more than 100 hours of activity a week.
- "Hours of sleep" here is the time between falling asleep and waking up, so it doesn't take out time awake at night.
- Diabetes-range HbA1c undercounts people with diabetes, because good treatment brings the number down.
- The survey has a limited number of sampling areas, which makes complicated comparisons less certain than the sample size suggests.
- The data is from 2017–2018, before the pandemic changed how many people sleep and exercise.

What I can say is this: in a large, carefully measured sample of American adults, **being very active went along with clearly lower odds of obesity. Sleeping more went along with a slightly lower average BMI, and nothing clearer than that.**

## How I did it

1. **Got the data.** Downloaded five files from the CDC (demographics, body measurements, sleep, physical activity and blood sugar).
2. **Joined them.** Every file has a person ID, so I matched each person's records across all five, and checked that nobody was duplicated or lost.
3. **Cleaned them.** Kept examined adults who weren't recorded as pregnant, turned hidden "refused to answer" codes (like 9999) into blanks, combined weekday and weekend sleep into one number, and turned 15 activity questions into total active minutes per week.
4. **Weighted them.** Used the survey weights and the survey's design so the results and their uncertainty represent U.S. adults.
5. **Checked them.** Reproduced the CDC's published obesity numbers, and checked the uncertainty calculations against a standard statistics package (R's `survey`).
6. **Analyzed and charted.** Compared groups, then used logistic regression to compare like with like.

Everything was done in Python with pandas, seaborn and statsmodels. Two techniques were new for this project: **survey weights with design-based error bars** and **logistic regression**. The [full notebook](https://github.com/BurhanZafar1/cs215/blob/main/final-project/Final_Project_Burhan.ipynb) has all the code, the checks, the limitations, and a reflection on the process, including the mistakes in the first version and how they were found. You can also [run it yourself in Colab](https://colab.research.google.com/github/BurhanZafar1/cs215/blob/main/final-project/Final_Project_Burhan.ipynb).

## If I had more time

- Combine several years of NHANES to get more people, which would make the uncertain results (like the young age groups and the sleep comparison) clearer.
- Add diet, income and medication data.
- Separate activity at work from exercise, since a physical job and a daily run might not relate to weight the same way.

---

**Data:** CDC National Center for Health Statistics, [NHANES 2017–2018](https://wwwn.cdc.gov/nchs/nhanes/continuousnhanes/default.aspx?BeginYear=2017).
**Tools and credits:** Python (pandas, seaborn, statsmodels), with R's `survey` package used as a check. I chose the topic, data and questions. Claude (AI) wrote most of the code, ran the analysis, audited it, and wrote the first draft of this page. The full list of resources and a detailed AI-use statement are at the end of the notebook.
