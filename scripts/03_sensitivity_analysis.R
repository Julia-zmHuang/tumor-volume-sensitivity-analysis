library(dplyr)

# Identify potential outliers using sex-specific IQR thresholds
tumor_flagged <- tumor_long |>
  group_by(Sex) |>
  mutate(
    Q1 = quantile(VolumePercent, 0.25),
    Q3 = quantile(VolumePercent, 0.75),
    IQR = IQR(VolumePercent),
    LowerFence = Q1 - 1.5 * IQR,
    UpperFence = Q3 + 1.5 * IQR,
    IsOutlier = VolumePercent < LowerFence | VolumePercent > UpperFence,
    ExtremeLowerFence = Q1 - 3 * IQR,
    ExtremeUpperFence = Q3 + 3 * IQR,
    IsExtreme = VolumePercent < ExtremeLowerFence |
      VolumePercent > ExtremeUpperFence
  ) |>
  ungroup()

# Inspect flagged observations and count potential outliers by sex
tumor_flagged |>
  filter(IsOutlier) |>
  select(Sex, VolumePercent, IsExtreme) |>
  print()

tumor_flagged |>
  group_by(Sex) |>
  summarise(
    OutlierCount = sum(IsOutlier),
    ExtremeCount = sum(IsExtreme)
  ) |>
  print()

# Create separate datasets for sensitivity analysis
data_original <- tumor_flagged
data_no_extreme <- tumor_flagged |>
  filter(!IsExtreme)
data_no_outliers <- tumor_flagged |>
  filter(!IsOutlier)

# Verify the sample size of each dataset
stopifnot(nrow(data_original) == nrow(tumor_long),
          nrow(data_no_extreme) == nrow(tumor_long) - sum(tumor_flagged$IsExtreme),
          nrow(data_no_outliers) == nrow(tumor_long) - sum(tumor_flagged$IsOutlier))

# Calculate sex-specific descriptive statistics for each scenario
summarize_scenario <- function(data, scenario_name) {
  data |>
    group_by(Sex) |>
    summarise(
      Scenario = scenario_name,
      N = n(),
      Mean = mean(VolumePercent),
      Median = median(VolumePercent),
      SD = sd(VolumePercent),
      IQR = IQR(VolumePercent)
    )
}

result_original <-
  summarize_scenario(data_original, "Original")
result_no_extreme <-
  summarize_scenario(data_no_extreme, "Extreme outliers excluded")
result_no_outliers <-
  summarize_scenario(data_no_outliers, "All flagged outliers excluded")

sensitivity_summary <- bind_rows(
  result_original,
  result_no_extreme,
  result_no_outliers
)
print(sensitivity_summary)

# Perform Welch's t-test and extract results for each scenario
run_welch_test <- function(data, scenario_name) {
  result <- t.test(
    VolumePercent ~ Sex,
    data = data
  )
  tibble(
    Scenario = scenario_name,
    MeanDifference = unname(result$estimate[1] - result$estimate[2]),
    LowerCI = result$conf.int[1],
    UpperCI = result$conf.int[2],
    TStatistic = result$statistic,
    DF = result$parameter,
    PValue = result$p.value
  )
}

test_original <- run_welch_test(data_original, "Original")
test_no_extreme <- run_welch_test(data_no_extreme, "Extreme outliers excluded")
test_no_outliers <- run_welch_test(data_no_outliers, "All flagged outliers excluded")
test_summary <- bind_rows(
  test_original,
  test_no_extreme,
  test_no_outliers
)
print(test_summary, width = Inf)
