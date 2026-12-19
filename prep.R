library(tidyverse)

# all trips from July to September 2025
trips <- read_csv("data_raw/metro-trips-2025-q3.csv")

# count rides per day
daily_rides <- trips |>
  mutate(date = as_date(mdy_hm(start_time))) |>
  filter(date >= ymd("2025-07-01"), date <= ymd("2025-09-30")) |>
  count(date, name = "rides")

# daily high temperatures for downtown LA, from Open-Meteo
weather_url <- "https://archive-api.open-meteo.com/v1/archive?latitude=34.05&longitude=-118.25&start_date=2025-07-01&end_date=2025-09-30&daily=temperature_2m_max&temperature_unit=fahrenheit&timezone=America/Los_Angeles&format=csv"
weather_lines <- read_lines(weather_url)
data_start <- which(str_detect(weather_lines, "^time"))
weather <- read_csv(I(paste(weather_lines[(data_start + 1):length(weather_lines)], collapse = "\n")),
                    col_names = c("date", "temp_max"))

# holidays count with weekends, since ridership acts like a weekend then
holidays <- ymd(c("2025-07-04", "2025-09-01"))

daily <- daily_rides |>
  left_join(weather, by = "date") |>
  mutate(day_type = if_else(wday(date) %in% c(1, 7) | date %in% holidays,
                            "Weekends and holidays", "Weekdays"))

# save the small file the app will use
dir.create("data", showWarnings = FALSE)
write_csv(daily, "data/daily_rides.csv")

# quick check
summary(daily)
