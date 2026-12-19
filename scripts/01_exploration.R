library(dplyr)
library(tidyr)

tumor_data <- read.csv("data/tumor_volume.csv")

# Inspect the structure of simulated data and check for missing values
head(tumor_data)
dim(tumor_data)
names(tumor_data)
str(tumor_data)
summary(tumor_data)
stopifnot(all(c("Female", "Male") %in% names(tumor_data)),
          is.numeric(tumor_data$Female), is.numeric(tumor_data$Male),
          all(is.finite(tumor_data$Female)), all(is.finite(tumor_data$Male)))

# Represent each mouse as an individual observation
# VolumePercent represents post-treatment tumor volume as a percentage
# of baseline tumor volume. All observations are simulated.
tumor_long <- tumor_data |>
  pivot_longer(
    cols = c(Female, Male),
    names_to = "Sex",
    values_to = "VolumePercent"
  )

# Treat sex as a categorical variable
tumor_long$Sex <- factor(tumor_long$Sex, levels = c("Female", "Male"))

# Verify the data structure and sample counts after reshaping
head(tumor_long)
dim(tumor_long)
str(tumor_long)
levels(tumor_long$Sex)
table(tumor_long$Sex)

# Summarize the distribution of tumor volume percentages by sex
summary_stats <- tumor_long |>
  group_by(Sex) |>
  summarise(
    N = n(),
    Mean = mean(VolumePercent),
    Median = median(VolumePercent),
    SD = sd(VolumePercent),
    Min = min(VolumePercent),
    Max = max(VolumePercent),
    IQR = IQR(VolumePercent)
  )
print(summary_stats)
