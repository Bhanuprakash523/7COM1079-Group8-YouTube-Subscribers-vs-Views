analysis_data <- youtube_data %>%
  select(subscribers, video.views) %>%
  rename(video_views = video.views)

cat("\n--- Selected variables ---\n")
print(summary(analysis_data))

cat("\nMissing values in selected variables:\n")
print(colSums(is.na(analysis_data)))

# Zero video-view channels are kept in the main analysis
analysis_data <- analysis_data %>%
  drop_na()

cat("\nNumber of complete observations:", nrow(analysis_data), "\n")
cat(
  "Channels with zero recorded video views:",
  sum(analysis_data$video_views == 0),
  "\n"
)
