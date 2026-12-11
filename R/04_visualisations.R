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

subscribers_histogram <- ggplot(
  analysis_data,
  aes(x = subscribers)
) +
  geom_histogram(bins = 30) +
  labs(
    title = "Distribution of YouTube Subscribers",
    x = "Number of subscribers",
    y = "Number of channels"
  ) +
  theme_minimal()

print(subscribers_histogram)

views_histogram <- ggplot(
  analysis_data,
  aes(x = video_views)
) +
  geom_histogram(bins = 30) +
  labs(
    title = "Distribution of Total Video Views",
    x = "Total video views",
    y = "Number of channels"
  ) +
  theme_minimal()

print(views_histogram)

if (!dir.exists("results")) {
  dir.create("results")
}

ggsave("results/scatter_plot.png", scatter_plot, width = 8, height = 6, dpi = 300, bg = "white")
ggsave("results/subscribers_histogram.png", subscribers_histogram, width = 8, height = 6, dpi = 300, bg = "white")
ggsave("results/video_views_histogram.png", views_histogram, width = 8, height = 6, dpi = 300, bg = "white")
