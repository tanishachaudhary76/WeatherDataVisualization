# Weather Data Visualization and Temperature Analysis

A beginner-friendly R project for exploring daily temperatures.

## Current milestone

The starter dataset contains 30 **sample (synthetic)** temperature observations
from December 2025. It is for learning CSV import and data exploration; it is
not verified historical weather data for one location.


## Open and run in RStudio

1. In RStudio, choose **File > New Project > Existing Directory** and select
   this folder. (RStudio will create the project file.)
2. Open `weather_analysis.R`.
3. Run the script from top to bottom. Keep `weather_data.csv` in this folder.

The script uses `getwd()` to show the project directory, `read.csv()` to load
the dataset, `head()` to preview rows, `str()` to inspect column types, and
`as.Date()` to convert the date strings. It also reports the mean, median,
maximum, minimum, and standard deviation of the non-missing temperatures, along
with the first hottest and coldest dates. If there are no non-missing
temperatures, the script stops with an explanatory error.
