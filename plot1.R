# importing libraries
library(tidyverse)

# getting the data from the rds files
# nei is the summary scc_pm25 dataframe
# scc is the source classification codes
nei <- readRDS("summarySCC_PM25.rds")
scc <- readRDS("Source_Classification_Code.rds")

nei_year <- nei %>% 
    group_by(year) %>% 
    summarise(total_emissions = sum(Emissions, na.rm = TRUE))

png("plot1.png", width = 480, height = 480)

with(nei_year, 
     plot(year, total_emissions, 
          type = "b",
          col = "blue",
          xlab = "Year", 
          ylab = "Total Emissions (tons)",
          main = "Total Emissions in the United States by Year",
          pch = 19))

dev.off()




