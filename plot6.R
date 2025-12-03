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

# filtering for vehicles and maryland from nei dataframe
vehicle <- nei %>% 
    filter(SCC %in% vehicle_scc$SCC) %>% 
    filter(fips %in% c("24510", "06037"))

vehicle_year <- vehicle %>% 
    group_by(year, fips) %>% 
    summarise(total_emissions = sum(Emissions, na.rm = TRUE)) %>% 
    mutate(city = recode(fips,
                         "24510" = "Baltimore",
                         "06037" = "Los Angeles"))

# generating plot6
png("plot6.png", width = 480, height = 480)

ggplot(vehicle_year, aes(year, total_emissions, color = city)) +
    geom_line(linewidth = 1) +
    geom_point(size = 3) +
    labs(title = "Changes in Total Emissions in Baltimore City and 
         Los Angeles County over time",
         x = "Year",
         y = "Total Emissions (tons)",
         color = "City")

dev.off()