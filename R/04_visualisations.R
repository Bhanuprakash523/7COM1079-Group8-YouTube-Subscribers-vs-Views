scatter_plot <- ggplot(
  analysis_data,
  aes(x = subscribers, y = video_views)
) +
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE, formula = y ~ x) +
  labs(
    title = "Relationship Between YouTube Subscribers and Video Views",
    x = "Number of subscribers",
    y = "Total video views"
  ) +
  theme_minimal()

print(scatter_plot)
