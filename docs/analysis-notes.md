# Revisiting my BILD 5 analysis

Julia Huang · Original project completed December 2025 · Reanalysis December 2026

## Why I asked about sex

In [Shen et al. (2024), section 2.1](https://doi.org/10.3389/fphar.2024.1500731), the authors described using male mice in a study of berberine-loaded nanoparticles. I wondered whether female mice would show a similar pattern. For my UC San Diego BILD 5 project, I explored that question with simulated data from two treated groups.

I originally framed the question in terms of equal treatment effects. The data let me ask a narrower question. Among simulated treated mice, how much did mean tumor volume as a percentage of baseline differ between females and males? Without an untreated group for each sex, I cannot separate a difference in treatment effects from a difference that would have occurred anyway. A nonsignificant difference also cannot establish equivalence.

## Where 64 per group came from

My original planning exercise assumed a standardized mean difference of 0.5, a two-sided significance level of 0.05 and 80% power. A conventional equal-variance calculation gives about 63.8 observations per group, rounded up to 64.

```r
power.t.test(delta = 0.5, sd = 1, sig.level = 0.05, power = 0.8,
             type = "two.sample", alternative = "two.sided")
```

I chose 0.5 as a planning assumption. The observed groups had very different spreads, so this calculation offers no guarantee of 80% power for the Welch comparisons.

## The line that changed the result

My original analysis kept observations with `PTC < 90`. This removed two male values, 90 and 900. But 90 means that 90% of baseline volume remained, a 10% decrease. Its position in the upper tail alone gave me little reason to discard it.

When I reran the comparison, I kept all 128 observations as the primary analysis. I then applied two exploratory IQR rules to the same original groups. In this dataset the 1.5 × IQR rule happened to select the same two observations as my old cutoff. That explains why the last row reproduces my original p-value.

| What I kept | Female minus male mean (percentage points) | Welch p |
|---|---:|---:|
| All observations | −5.84 | 0.6743 |
| All except 900 | +7.68 | 0.0108 |
| All except 900 and 90 | +8.58 | 0.0032 |

Excluding 900 shifted the estimate by 13.52 points. Excluding 90 as well shifted it by another 0.90 points. The median stayed higher in females in all three comparisons. This is why I now report how individual observations influence the estimate alongside the test results.

## Checking the scale

My original figure used `PTC_sqrt`, while the Welch test used `PTC`. I described the means as transformed, even though the test returned means on the original scale. The revised figures and tests use the same scale throughout. I also changed the response label to “percentage of baseline” because a value of 100 represents no change.

[Back to results](../README.md) · [Analysis script](../scripts/03_sensitivity_analysis.R)
