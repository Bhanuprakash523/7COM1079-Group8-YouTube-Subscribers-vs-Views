library(tidyverse)

data_file <- "Global YouTube Statistics.csv"

if (!file.exists(data_file)) {
  data_file <- file.choose()
}

youtube_data <- read.csv(
  data_file,
  fileEncoding = "Latin1",
  check.names = TRUE,
  stringsAsFactors = FALSE
)

cat("\n--- Dataset overview ---\n")
cat("Rows:", nrow(youtube_data), "\n")
cat("Columns:", ncol(youtube_data), "\n\n")

print(names(youtube_data))
