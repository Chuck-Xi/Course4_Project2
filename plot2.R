# importing libraries
library(tidyverse)

# getting the data from the rds files
# nei is the summary scc_pm25 dataframe
# scc is the source classification codes
nei <- readRDS("summarySCC_PM25.rds")
scc <- readRDS("Source_Classification_Code.rds")

# filtering for Baltimore City Maryland
baltimore <- nei %>% 
    filter(fips == "24510")

baltimore_year <- baltimore %>% 
    group_by(year) %>% 
    summarise(total_emissions = sum(Emissions, na.rm = TRUE))

# generating plot2
png("plot2.png", width = 480, height = 480)

with(baltimore_year, 
     plot(year, total_emissions,
          type = "b",
          col = "black",
          lwd = 2,
          ylim = c(0, max(baltimore_year$total_emissions) * 1.1),
          xlab = "Year", 
          ylab = "Total Emissions (tons)",
          main = "Total Emissions in Baltimore City by Year",
          pch = 19))

dev.off()