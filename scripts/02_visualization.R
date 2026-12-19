library(ggplot2)

# Visualize the full distribution and identify potential outliers
p_raw <- ggplot(tumor_long, aes(x = Sex, y = VolumePercent, fill = Sex)) +
  geom_boxplot() +
  labs(
    title = "Post-treatment Tumor Volume Distribution by Sex",
    x = "Sex",
    y = "Tumor volume (% of baseline)"
  ) +
  theme_classic() +
  theme(legend.position = "none")
if (interactive()) print(p_raw)
ggsave(
  filename = "figures/tumor_volume_distribution.png",
  plot = p_raw,
  width = 8,
  height = 5,
  units = "in",
  dpi = 300
)

# Zoom in on the central distribution while retaining all observations
p_zoom <- p_raw +
  coord_cartesian(ylim = c(0, 100)) +
  labs(
    subtitle = "Values above 100% are off scale but included in the boxplot statistics"
  )
if (interactive()) print(p_zoom)
ggsave(
  filename = "figures/tumor_volume_zoomed.png",
  plot = p_zoom,
  width = 8,
  height = 5,
  units = "in",
  dpi = 300
)
