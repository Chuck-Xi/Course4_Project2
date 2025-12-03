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

baltimore_yt <- baltimore %>%
    group_by(year, type) %>% 
    summarise(total_emissions = sum(Emissions, na.rm = TRUE))

# generating plot3
png("plot3.png", width = 480, height = 480)

ggplot(baltimore_yt, aes(year, total_emissions, color = type)) +
    geom_line(linewidth = 1) +
    geom_point(size = 3) +
    labs(title = "Total Emissions in Baltimore City by Year and Type",
         x = "Year",
         y = "Total Emissions (tons)")

dev.off()