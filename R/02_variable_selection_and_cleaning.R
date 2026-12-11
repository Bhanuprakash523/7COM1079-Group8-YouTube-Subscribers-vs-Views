analysis_data <- youtube_data %>%
  select(subscribers, video.views) %>%
  rename(video_views = video.views)

cat("\n--- Selected variables ---\n")
print(summary(analysis_data))
