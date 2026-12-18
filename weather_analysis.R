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
