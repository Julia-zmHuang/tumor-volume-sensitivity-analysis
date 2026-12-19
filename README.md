# How much can one observation change a mean difference?

In a simulated sample of 128 mice, excluding one male observation at 900% of baseline reversed the direction of the mean difference. The female median stayed higher across all three scenarios.

## Project Background

This project builds on a research proposal I developed in BILD 5 (Data Analysis and Design for Biologists) at UC San Diego. After revisiting my original analysis, I became interested in how individual data preprocessing decisions could influence statistical conclusions. I independently extended the project into a sensitivity analysis, implementing a reproducible R workflow to compare outlier exclusion strategies and evaluate the stability of the results.

My original cutoff removed two observations from the same group. [Read how I chose the sample size, checked the outcome scale and revisited that cutoff](docs/analysis-notes.md).

The [simulated course data](data/tumor_volume.csv) contain two independent groups. The analysis was inspired by [Shen et al. (2024)](https://doi.org/10.3389/fphar.2024.1500731). These simulated observations do not come from that paper.

## Results

![Female minus male estimates with 95% confidence intervals](figures/sensitivity_forest_plot.png)

Volume is measured as a percentage of baseline. A value of 40 means that 40% of the baseline volume remains. Differences below are female minus male in percentage points.

| Scenario | N (F / M) | Difference | Nominal 95% CI | Welch p |
|---|---:|---:|---:|---:|
| Original (all observations) | 64 / 64 | -5.84 | [-33.48, 21.79] | 0.6743 |
| Extreme outliers excluded | 64 / 63 | +7.68 | [1.81, 13.55] | 0.0108 |
| All flagged outliers excluded | 64 / 62 | +8.58 | [2.93, 14.23] | 0.0032 |

The full sample is the primary analysis. Its interval spans zero and includes substantial differences in either direction. Removing 900 reduces the male standard deviation from 109.7 to 18.3 and shifts the male median by only 0.53 points. Both flagged values are in the male group. Excluding 90 after excluding 900 changes the difference by just 0.90 percentage points.

[Full distribution](figures/tumor_volume_distribution.png) · [Zoomed view](figures/tumor_volume_zoomed.png) · [Descriptive statistics](results/descriptive.csv) · [Welch results](results/welch.csv)

## Method and limits

Each column represents a separate group of 64 simulated mice. Row positions do not define pairs. Within each group, the script computes Q1 and Q3 once on the full sample. It flags values below Q1 − k × IQR or above Q3 + k × IQR, using k = 3 for extreme values and k = 1.5 for all flagged values. The zoomed boxplot uses all observations.

Each scenario uses a two-sided Welch test. The scenarios share observations. Severe skew can affect the full-sample interval, and the filtered intervals and p-values ignore the uncertainty from selecting observations by outcome. The comparisons are exploratory. They cannot establish measurement error or treatment efficacy.

## Run from the project root

Tested with R 4.5.0. Install the packages once in R.

```r
install.packages(c("dplyr", "tidyr", "ggplot2"))
```

Then run in a terminal.

```sh
Rscript --vanilla run_analysis.R
```

The entry script runs the numbered analysis scripts and regenerates three PNGs in `figures/` and two CSVs in `results/`. The analysis checks sample counts, table dimensions and interval bounds.

## Acknowledgments

I used ChatGPT and Codex for guided learning, debugging support, code review, and assistance with documentation and reproducibility checks.
