descriptive_stats <- analysis_data %>%
  pivot_longer(everything(), names_to = "variable", values_to = "value") %>%
  group_by(variable) %>%
  summarise(
    n = n(),
    mean = mean(value),
    sd = sd(value),
    median = median(value)
  )

cat("\n--- Descriptive statistics ---\n")
print(descriptive_stats, width = Inf)
