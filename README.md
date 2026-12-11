# YouTube subscribers and total video views

7COM1079 Team Research and Development Project, Group 8, University of Hertfordshire.

## Research question

Is there a statistically significant correlation between subscribers and total video views for the YouTube channels in the Global YouTube Statistics 2023 dataset?

- **H0:** there is no linear correlation between subscribers and total video views.
- **H1:** there is a linear correlation between subscribers and total video views.

Pearson's correlation test, two-tailed, at a 5% significance level.

## Data

`Global YouTube Statistics.csv` is dataset Ds075 (Global YouTube Statistics 2023, Kaggle), kept as downloaded: 995 channels and 28 variables. We use `subscribers` and `video.views`.

## Result

Pearson's r = 0.751 (t = 35.84, df = 993, p < 0.001, 95% CI 0.723 to 0.777), so we reject H0: channels with more subscribers tend to have more total video views. Without the 8 channels that show zero views, r = 0.824 (n = 987), so the conclusion holds. Both variables are strongly right-skewed (skewness 5.5 and 7.2), which is a limitation for Pearson's test.

## How to run

Open the `.Rproj` file in RStudio and run `run_all.R`. It needs tidyverse (`install.packages("tidyverse")`) and runs the scripts in `R/` in order:

| Script | What it does |
|---|---|
| `R/01_data_import_and_inspection.R` | reads the CSV, checks size, missing values and duplicates |
| `R/02_variable_selection_and_cleaning.R` | keeps the two variables and drops incomplete rows |
| `R/03_descriptive_statistics.R` | mean, SD, median, IQR and skewness, saved to `results/` |
| `R/04_visualisations.R` | scatter plot and two histograms, saved to `results/` |
| `R/05_correlation_test.R` | Pearson test, decision on H0 and a sensitivity check |

## Team

| Name | GitHub |
|---|---|
| Srivani Ramdeni | SrivaniRamdeni |
| Pavan Davuluri | pd25abe |
| Bhanuprakash Tatineni | Bhanuprakash523 |
| Amara Nageswara Rao Devarapu | amar983 |
| Sri Sathvika Bakkamanthula | sathvi1704 |
