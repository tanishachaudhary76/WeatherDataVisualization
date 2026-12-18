# Weather Data Visualization and Temperature Analysis
# Start with this script in RStudio after opening this folder as an RStudio
# Project. The CSV file should stay in the same folder as this script.

# Show the current working directory. In an RStudio Project, this should be
# the project folder.
getwd()

# Import the CSV file into a data frame.
weather <- read.csv("weather_data.csv", stringsAsFactors = FALSE)

# Preview a few rows and check the columns and their data types.
head(weather)
str(weather)

# The CSV dates use day-month-year format; convert the Date column to R dates.
weather$Date <- as.Date(weather$Date, format = "%d-%m-%Y")

# Check that the dates were imported as dates.
head(weather)
str(weather)

# Keep non-missing temperature values for the calculations.
temperatures <- weather$Temperature_C[!is.na(weather$Temperature_C)]

# Stop with a clear message if there are no temperatures to analyze.
if (length(temperatures) == 0) {
  stop("There are no valid temperature values to analyze.")
}

# Calculate descriptive statistics.
mean_temperature <- mean(temperatures)
median_temperature <- median(temperatures)
maximum_temperature <- max(temperatures)
minimum_temperature <- min(temperatures)
temperature_sd <- sd(temperatures)

# Find the first rows with the hottest and coldest temperatures.
hottest_index <- which.max(weather$Temperature_C)
coldest_index <- which.min(weather$Temperature_C)

# Print a readable summary in the R console.
cat("\nTemperature summary\n")
cat("-------------------\n")
cat("Valid temperature observations:", length(temperatures), "\n")
cat("Mean temperature:", round(mean_temperature, 2), "°C\n")
cat("Median temperature:", round(median_temperature, 2), "°C\n")
cat("Maximum temperature:", maximum_temperature, "°C\n")
cat("Hottest date:", format(weather$Date[hottest_index], "%d-%m-%Y"), "\n")
cat("Minimum temperature:", minimum_temperature, "°C\n")
cat("Coldest date:", format(weather$Date[coldest_index], "%d-%m-%Y"), "\n")
cat("Standard deviation:", round(temperature_sd, 2), "°C\n")
