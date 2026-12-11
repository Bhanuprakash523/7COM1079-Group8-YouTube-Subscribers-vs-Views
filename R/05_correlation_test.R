# H0: There is no linear correlation between subscribers and video views.
# H1: There is a linear correlation between subscribers and video views.

correlation_test <- cor.test(
  analysis_data$subscribers,
  analysis_data$video_views,
  method = "pearson",
  alternative = "two.sided"
)

cat("\n--- Pearson correlation test ---\n")
print(correlation_test)

significance_level <- 0.05
p_value <- correlation_test$p.value
correlation_coefficient <- unname(correlation_test$estimate)

cat("\nCorrelation coefficient:", correlation_coefficient, "\n")
cat("P-value:", p_value, "\n")

if (p_value < significance_level) {
  cat("Decision: Reject the null hypothesis (H0).\n")
} else {
  cat("Decision: Do not reject the null hypothesis (H0).\n")
}

# Sensitivity check without zero-view channels
positive_views_data <- analysis_data %>%
  filter(video_views > 0)

cat("\n--- Sensitivity check: excluding zero-view channels ---\n")
cat("Observations included:", nrow(positive_views_data), "\n")

sensitivity_test <- cor.test(
  positive_views_data$subscribers,
  positive_views_data$video_views,
  method = "pearson",
  alternative = "two.sided"
)

print(sensitivity_test)
