# importing libraries
library(tidyverse)

# getting the data from the rds files
# nei is the summary scc_pm25 dataframe
# scc is the source classification codes
nei <- readRDS("summarySCC_PM25.rds")
scc <- readRDS("Source_Classification_Code.rds")

# filtering for rows that contain vehicle in scc dataframe
vehicle_scc <- scc %>% 
    filter(str_detect(SCC.Level.Two, regex("vehicle", ignore_case = TRUE)) |
           str_detect(SCC.Level.Three, regex("vehicle", ignore_case = TRUE))
       )

# filtering for vehicles and Baltimore from nei dataframe
baltimore_vehicle <- nei %>% 
    filter(SCC %in% vehicle_scc$SCC,
           fips == "24510")

baltimore_vehicle_year <- baltimore_vehicle %>% 
    group_by(year) %>% 
    summarise(total_emissions = sum(Emissions, na.rm = TRUE))

# generating plot5
png("plot5.png", width = 480, height = 480)

with(baltimore_vehicle_year, 
     plot(year, total_emissions, 
          type = "b",
          col = "black",
          lwd = 2,
          ylim = c(0, max(baltimore_vehicle_year$total_emissions) * 1.1),
          xlab = "Year", 
          ylab = "Total Emissions (tons)",
          main = "Total Emissions from motor vehicle sources 
          in Baltimore City by Year",
          pch = 19))

dev.off()