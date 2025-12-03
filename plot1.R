# importing libraries
library(tidyverse)

# getting the data from the rds files
# nei is the summary scc_pm25 dataframe
# scc is the source classification codes
nei <- readRDS("summarySCC_PM25.rds")
scc <- readRDS("Source_Classification_Code.rds")

# aggregating data to year and calculating total emissions
nei_year <- nei %>% 
    group_by(year) %>% 
    summarise(total_emissions = sum(Emissions, na.rm = TRUE))

# generating plot1
png("plot1.png", width = 480, height = 480)

with(nei_year, 
     plot(year, total_emissions, 
          type = "b",
          col = "black",
          lwd = 2,
          ylim = c(0, max(nei_year$total_emissions) * 1.1),
          xlab = "Year", 
          ylab = "Total Emissions (tons)",
          main = "Total Emissions in the United States by Year",
          pch = 19))

dev.off()