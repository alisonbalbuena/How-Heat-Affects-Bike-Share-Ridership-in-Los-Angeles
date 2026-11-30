# How-Heat-Affects-Bike-Share-Ridership-in-Los-Angeles
R Shiny dashboard analyzing LA Metro Bike Share ridership vs. daily temperature (Summer 2025).
# How Heat Affects Bike Share Ridership in Los Angeles

**Live app:** https://alisonb.shinyapps.io/la-bike-heat/

## Overview
Extreme heat is becoming more common in U.S. cities, and it may discourage people from biking. This interactive R Shiny app explores how daily high temperatures relate to bike share ridership in Los Angeles during summer 2025.

## Features
- Slider to set what temperature counts as a "hot day"
- Dropdown to compare weekdays vs. weekends and holidays
- Scatter plot of daily rides vs. temperature
- Summary of average ridership on hot vs. mild days

## Key Finding
On weekdays, average ridership on hot days (91°F or higher) was only about 2% lower than on mild days, suggesting heat alone has a small effect on weekday bike share use in LA.

## Data
- **Trips:** LA Metro Bike Share, July to September 2025 (about 120,000 trips)
- **Weather:** daily high temperatures for downtown Los Angeles from Open-Meteo

## Files
- `prep.R` cleans the raw trip data, adds temperatures, and summarizes rides by day
- `app.R` is the Shiny app
- `data/daily_rides.csv` is the daily summary the app uses

## Tools
R, Shiny, tidyverse, lubridate, ggplot2, shinyapps.io

## Next Steps
Atlanta does not publish bike share trip data, so I plan to build a bike-mounted temperature sensor to collect heat data on Atlanta bike routes and extend this app with it.
