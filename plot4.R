# importing libraries
library(tidyverse)

# getting the data from the rds files
# nei is the summary scc_pm25 dataframe
# scc is the source classification codes
nei <- readRDS("summarySCC_PM25.rds")
scc <- readRDS("Source_Classification_Code.rds")

# filtering for rows that contain coal in scc dataframe
coal_scc <- scc %>% 
    filter(str_detect(SCC.Level.One, regex("comb", ignore_case = TRUE)) &
           (
           str_detect(SCC.Level.Two, regex("coal", ignore_case = TRUE)) |
           str_detect(SCC.Level.Three, regex("coal", ignore_case = TRUE)) |
           str_detect(SCC.Level.Four, regex("coal", ignore_case = TRUE))
           )
        )

# filtering for coal scc in nei dataframe
nei_coal <- nei %>% 
    filter(SCC %in% coal_scc$SCC)

# group by year to generate dataframe for plotting
nei_coal_year <- nei_coal %>% 
    group_by(year) %>% 
    summarise(total_emissions = sum(Emissions, na.rm = TRUE))

# generating plot4
png("plot4.png", width = 480, height = 480)

with(nei_coal_year, 
     plot(year, total_emissions, 
          type = "b",
          col = "black",
          lwd = 2,
          ylim = c(0, max(nei_coal_year$total_emissions) * 1.1),
          xlab = "Year", 
          ylab = "Total Emissions (tons)",
          main = "Total Emissions from coal combustion-related sources 
          in the United States by Year",
          pch = 19))

dev.off()