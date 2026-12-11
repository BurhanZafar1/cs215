---
title: Sleep, Exercise, Weight and Blood Sugar
---

# I checked the "sleep more, move more" advice against 4,797 Americans. Only half of it held up.

*By Burhan Zafar · CS/Math 215 Final Project · December 2026*

[← Back to home](../) · [Full analysis notebook](https://github.com/BurhanZafar1/cs215/blob/main/final-project/Final_Project_Burhan.ipynb) · [Code and data on GitHub](https://github.com/BurhanZafar1/cs215/tree/main/final-project)

---

Everyone has heard the advice: get enough sleep, stay active, keep your weight down. It gets repeated so often that it's easy to assume each piece matters about the same.

I wanted to see what it looks like in real data. So I took a national health survey where thousands of Americans were weighed, measured and blood-tested by professionals, and asked a simple question: **how are sleep, exercise, weight and blood sugar actually connected?**

The short answer:

- **Exercise held up.** Very active adults had clearly lower odds of obesity and of high blood sugar than inactive adults.
- **Sleep mostly didn't.** People who sleep less do weigh a little more, but the difference is small, and it faded once I compared people of the same age, sex and activity level.
- **Age turned out to be the biggest factor for blood sugar**, bigger than weight.

Here's how I got there.

## The data: a survey that actually measures people

Most health surveys just ask people questions, and people are not great at reporting their own weight. The CDC's [National Health and Nutrition Examination Survey (NHANES)](https://www.cdc.gov/nchs/nhanes/) is different. About 9,000 people every two years are interviewed at home and then examined in a mobile clinic, where staff measure their height and weight and take blood.

I used the 2017–2018 survey, so everything here describes U.S. adults (age 20 and older) in 2017 and 2018. I focused on four things for each person:

- **Sleep:** average hours per night (self-reported)
- **Activity:** minutes per week of moderate or hard physical activity, from work, getting around and exercise (self-reported)
- **BMI:** body mass index, from measured height and weight. A BMI of 30 or more counts as obesity.
- **HbA1c:** a blood test that shows average blood sugar over about three months. A value of 6.5% or higher is in the diabetes range.

After removing children, pregnant women, and anyone missing one of those four measurements, I had **4,797 adults**.

### One catch: the survey is lopsided on purpose

NHANES deliberately includes extra people from some groups so that there are enough of them to study. That means the raw data doesn't look like the country.

![Bar chart comparing the share of each race and ethnicity group in the sample and in the US](figures/weights_matter.png)

White adults are 35% of the people in my data but 63% of U.S. adults. To fix this, every person in the survey comes with a **weight**: the number of Americans they stand for (anywhere from about 4,600 to 420,000). All the numbers on this page use those weights, so they describe U.S. adults and not just the people who happened to be surveyed.

A quick check that this worked: my weighted obesity rate came out to **42.6%**. The CDC's own published figure for adults in the same years is [42.4%](https://www.cdc.gov/nchs/products/databriefs/db360.htm) (theirs is adjusted for age, so a small difference is expected).

## Finding 1: People who sleep less weigh a little more

![Two line charts: average BMI and percent with obesity go down as sleep goes up](figures/q1_sleep_bmi.png)

Adults who sleep under 6 hours a night have an average BMI of **30.9**. For those who sleep 9 hours or more, it's **29.2**. The share with obesity drops from 46% to 41%.

That's a real pattern, but a small one. The gap is about 11 or 12 pounds for someone who is 5'7". The vertical bars show how uncertain each estimate is, and they overlap a lot. Hours of sleep explain almost none of the difference in weight from one person to the next.

## Finding 2: Active people are less likely to have obesity, once they hit the guideline

Health guidelines recommend at least 150 minutes of moderate activity a week. I split adults into four groups based on that.

![Violin plot of BMI by activity level, and bar chart of obesity rate by activity level](figures/q2_activity_bmi.png)

The left chart shows the full range of BMIs among the people surveyed in each group (wider means more people at that BMI). The right chart shows the obesity rate, weighted to represent U.S. adults.

- **47%** of inactive adults (zero active minutes a week) have obesity.
- Doing a little activity, but less than the guideline, makes no visible difference (48%).
- For adults who meet the guideline (42%) or do at least double it (40%), the rate is lower.

Notice how much the shapes on the left overlap, though. There are very active people with high BMIs and inactive people with low ones. Activity shifts the odds. It doesn't decide anyone's weight.

Also, about **1 in 5 U.S. adults report no activity at all** in a typical week, counting work, walking and exercise together.

## Finding 3: Blood sugar climbs with weight, and even more with age

![Heatmaps of average HbA1c and percent in the diabetes range by BMI group and age group](figures/q3_hba1c_heatmap.png)

Each box is a group of adults. The right-hand chart shows what percent of them have blood sugar in the diabetes range.

The numbers get bigger going down (heavier) and going across (older). In the top-left corner, healthy-weight adults aged 20–39, it's **0.4%**. In the bottom-right, adults 60 and older with obesity, it's **24.8%**, or about 1 in 4.

What surprised me most: **age matters more than weight.** A healthy-weight person aged 60 or older is more likely to have diabetes-range blood sugar (10.0%) than a person aged 20–39 with obesity (3.4%).

## Finding 4: When everything is compared at once, sleep drops out

There's a problem with the charts above. The groups differ in more than one way. Very active adults are 9 years younger on average than inactive adults (45 vs. 54), and more of them are men. So is it the activity that's linked to lower weight, or just being younger?

To separate these, I used a method called **logistic regression**. It looks at several factors at once and estimates the effect of each one *while holding the others steady*. In other words, it compares people who are the same age and sex and differ only in, say, how active they are.

![Forest plot of odds ratios for obesity and for diabetes-range blood sugar](figures/q4_odds_ratios.png)

**How to read this:** each dot compares one group to a baseline group: someone who sleeps 7–8 hours, is inactive, is 20–39 and male (and, in the right-hand chart, a healthy weight). A dot on the dashed line means no difference. Left means lower odds, right means higher odds. The line through each dot shows the uncertainty. **Red means the difference is clear. Gray means it could easily be no difference at all.**

**For obesity (left):**
- Every sleep group is gray. Once age, sex and activity are accounted for, I can't say sleep is related to obesity in this data.
- Being very active (300 or more active minutes a week) is the only red line: **23% lower odds** of obesity than inactive adults of the same age, sex and sleep.

**For diabetes-range blood sugar (right):**
- Age dominates. Adults 60 and older have about **10 times** the odds of adults aged 20–39.
- Obesity means about **3.7 times** the odds compared to a healthy weight.
- Very active adults have **38% lower odds** than inactive adults, even compared to people in the same weight group. So activity seems to be connected to blood sugar in a way that goes beyond weight.
- Sleep, again, shows nothing.

## What this does and doesn't mean

This doesn't prove that sleep is unimportant, or that exercise *causes* lower weight. The survey is a snapshot of each person at one moment, so I can't tell what came first. Having a higher weight can make it harder to exercise. Poor sleep can be caused by weight-related problems like sleep apnea. And I didn't look at diet, income or medications, which all matter.

A few other things to keep in mind:

- Sleep and activity are **self-reported**, and people tend to round up.
- "Hours of sleep" here is the time between falling asleep and waking up, so it doesn't take out time awake at night.
- A normal HbA1c doesn't always mean no diabetes. People who manage their diabetes well can have normal readings, so my numbers undercount them.
- The data is from 2017–2018, before the pandemic changed how many people sleep and exercise.

What I can say is this: in a large, carefully measured sample of American adults, **being active goes along with lower weight and lower blood sugar in a way that sleep doesn't**, and the first chart you make can tell a different story than the last one.

## How I did it

1. **Got the data.** Downloaded five files from the CDC (demographics, body measurements, sleep, physical activity and blood sugar).
2. **Joined them.** Every file has a person ID, so I matched each person's records across all five.
3. **Cleaned them.** Kept adults who aren't pregnant, turned hidden "refused to answer" codes (like 9999) into blanks, combined weekday and weekend sleep into one number, and turned 15 activity questions into total active minutes per week.
4. **Weighted them.** Used the survey weights so the results represent U.S. adults.
5. **Analyzed and charted.** Compared groups, then used logistic regression to look at everything at once.

Everything was done in Python with pandas, seaborn and statsmodels. Two techniques were new to me for this project: **survey weights** and **logistic regression**. The [full notebook](https://github.com/BurhanZafar1/cs215/blob/main/final-project/Final_Project_Burhan.ipynb) has all the code, the details of each step, the limitations, and my reflection on the process. You can also [run it yourself in Colab](https://colab.research.google.com/github/BurhanZafar1/cs215/blob/main/final-project/Final_Project_Burhan.ipynb).

## If I had more time

- Combine several years of NHANES to get more people and see whether these patterns have changed.
- Add diet, income and medication data.
- Separate activity at work from exercise, since a physical job and a daily run might not relate to weight the same way.

---

**Data:** CDC National Center for Health Statistics, [NHANES 2017–2018](https://wwwn.cdc.gov/nchs/nhanes/continuousnhanes/default.aspx?BeginYear=2017).
**Tools and credits:** Python (pandas, seaborn, statsmodels). I chose the topic, data and questions. Claude (AI) wrote most of the code, ran the analysis and wrote the first draft of this page. The full list of resources and a detailed AI-use statement are at the end of the notebook.
