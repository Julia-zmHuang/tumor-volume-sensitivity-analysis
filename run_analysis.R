dir.create("figures", showWarnings = FALSE)

source("scripts/01_exploration.R")
source("scripts/02_visualization.R")
source("scripts/03_sensitivity_analysis.R")
source("scripts/04_results_visualization.R")

# Check the output structure and save full-precision results.
stopifnot(nrow(sensitivity_summary) == 6L, nrow(test_summary) == 3L,
          !anyDuplicated(test_summary$Scenario),
          all(test_summary$LowerCI <= test_summary$MeanDifference),
          all(test_summary$UpperCI >= test_summary$MeanDifference))
dir.create("results", showWarnings = FALSE)
write.csv(sensitivity_summary, "results/descriptive.csv", row.names = FALSE)
write.csv(test_summary, "results/welch.csv", row.names = FALSE)
