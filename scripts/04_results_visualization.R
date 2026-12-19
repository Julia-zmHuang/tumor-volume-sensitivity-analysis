library(ggplot2)

# Compare mean differences and 95% confidence intervals across scenarios
plot_data <- test_summary
plot_data$Scenario <- factor(plot_data$Scenario, levels = rev(test_summary$Scenario))
p_forest <- ggplot(plot_data, aes(x = MeanDifference, y = Scenario)) +
  geom_errorbar(
    aes(xmin = LowerCI, xmax = UpperCI),
    orientation = "y",
    width = 0.15
  ) +
  geom_vline(
    xintercept = 0,
    linetype = "dashed",
    color = "grey50"
  ) +
  geom_point(size = 3, color = "#24557A") +
  labs(
    title = "Sensitivity of Mean Tumor Volume Differences to Outlier Exclusion",
    subtitle = "Points indicate mean differences with 95% confidence intervals",
    x = "Mean Difference (Female - Male, percentage points)",
    y = NULL
  ) +
  theme_classic()
if (interactive()) print(p_forest)
ggsave(
  filename = "figures/sensitivity_forest_plot.png",
  plot = p_forest,
  width = 10,
  height = 5,
  units = "in",
  dpi = 300
)
