skewness <- function(x) {
  mean((x - mean(x))^3) / sd(x)^3
}

descriptive_stats <- analysis_data %>%
  pivot_longer(everything(), names_to = "variable", values_to = "value") %>%
  group_by(variable) %>%
  summarise(
    n = n(),
    mean = mean(value),
    sd = sd(value),
    median = median(value),
    iqr = IQR(value),
    min = min(value),
    max = max(value),
    skewness = skewness(value)
  )

cat("\n--- Descriptive statistics ---\n")
print(descriptive_stats, width = Inf)

if (!dir.exists("results")) {
  dir.create("results")
}

write.csv(descriptive_stats, "results/descriptive_statistics.csv", row.names = FALSE)
