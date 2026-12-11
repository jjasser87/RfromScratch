# R From Scratch: An Intro to Data Analytics
# Chapter 12: Time Series Analysis (Dates, Times, and Trends with lubridate)

# Loading Required Packages ----
library(lubridate)
library(dplyr)
library(ggplot2)

# Getting the Current Date and Time ----
# Note: your output will reflect today's date and local clock
now()
today()

# Parsing Dates and Times ----
# Parse dates in "year-month-day", "month-day-year", and "day-month-year"
ymd("2023-12-31")
mdy("12-31-2023")
dmy("31-12-2023")

# Parse date-time strings (default time zone is UTC when tz is omitted)
ymd_hms("2023-12-31 23:59:59")
mdy_hms("12-31-2023 23:59:59")
dmy_hms("31-12-2023 23:59:59")
ymd_hms("2023-12-31 23:59:59", tz = "America/New_York")

# Parsing traps: ambiguous order, mixed formats, and text sorting
mdy("03/04/2026")   # March 4
dmy("03/04/2026")   # April 3
parse_date_time(
  c("2026-11-04", "11/04/2026", "4 Nov 2026"),
  orders = c("ymd", "mdy", "dmy")
)
# Dates stored as character strings sort alphabetically, not chronologically:
"11/4/2026" < "2/1/2026"   # TRUE!

# Extracting and Modifying Components ----
dt <- ymd_hms("2023-12-31 23:59:59")

year(dt)
month(dt)
day(dt)
hour(dt)
minute(dt)
second(dt)

# Modifying components in place or with update()
dt_mod <- dt
year(dt_mod) <- 2024
month(dt_mod) <- 1
dt_mod

update(dt, year = 2024, month = 1)

# Creating Date-Time Sequences ----
# seq() takes string intervals such as "1 month", "1 week", or "1 day"
seq(ymd("2023-01-01"), ymd("2023-12-31"), by = "1 month")
# seq(ymd("2023-01-01"), ymd("2023-12-31"), by = "1 week")
# seq(ymd("2023-01-01"), ymd("2023-12-31"), by = "1 day")

# Pitfall: adding months from the 31st can produce NA or roll over
ymd("2026-01-31") + months(1)       # NA (February 31 does not exist)
ymd("2026-01-31") %m+% months(1)    # "2026-02-28" (safe month-end roll-back)

# Arithmetic Operations: Periods, Durations, and Intervals ----
dt <- ymd_hms("2023-12-31 23:59:59")

dt + days(1)
dt - months(2)
dt + hours(1) + minutes(30) + seconds(15)

# Durations measure exact elapsed seconds (independent of calendar/DST)
dur <- dhours(1) + dminutes(30) + dseconds(15)
dur
dt + dur

# Periods measure human calendar units
# Note: adding 1 year, 2 months, 3 days to Dec 31 gives NA (Feb 31 doesn't exist);
# adding 3 months works (April 3, 2025).
period(year = 1, months = 2, days = 3)
dt + period(year = 1, months = 2, days = 3)   # NA
dt + period(year = 1, months = 3, days = 3)   # "2025-04-03 23:59:59 UTC"

# Intervals represent the span between two specific instants
int <- interval(ymd_hms("2023-01-01 00:00:00"), ymd_hms("2023-12-31 23:59:59"))
int

# Where periods and durations actually differ: Daylight Saving Time (fall back)
dst_start <- ymd_hms("2026-11-01 00:30:00", tz = "America/New_York")
dst_start + hours(2)    # Period: advances clock by 2 hours ("02:30:00 EST")
dst_start + dhours(2)   # Duration: adds 7200 elapsed seconds ("01:30:00 EST")
interval(
  ymd("2026-11-01", tz = "America/New_York"),
  ymd("2026-11-02", tz = "America/New_York")
) / dhours(1)           # 25 hours in the fall-back day!

# Dealing with Time Zones: with_tz() vs. force_tz() ----
dt_utc <- ymd_hms("2023-12-31 23:59:59", tz = "UTC")
tz(dt_utc)

# with_tz() displays the SAME instant in a different time zone (clock changes)
dt_ny_same_instant <- with_tz(dt_utc, tzone = "America/New_York")
dt_ny_same_instant
tz(dt_ny_same_instant)

# force_tz() keeps the SAME clock reading and reassigns the time zone (instant changes)
dt_ny_same_clock <- force_tz(dt_utc, tzone = "America/New_York")
dt_ny_same_clock

# Floor and Ceiling Functions ----
dt <- ymd_hms("2023-12-31 23:59:59")
floor_date(dt, unit = "month")
ceiling_date(dt, unit = "month")

# Working with the Bike Share Dataset (Capital Bikeshare, Washington, D.C.) ----
# Source: UCI Machine Learning Repository (University of California, Irvine)
# Covers hourly rentals across 2011 and 2012 (731 days).
# Season codes in this file: 1 = Winter, 2 = Spring, 3 = Summer, 4 = Fall.
# Normalized temp converts to Celsius via: temp_c = temp * 47 - 8.
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2012/hour.csv")
str(df)

# Convert dteday to a Date, extract components, and build an hourly timestamp (ts)
df <- df |>
  mutate(
    date = ymd(dteday),
    ts = ymd_h(paste(dteday, hr), tz = "America/New_York"),
    year = year(date),
    month = month(date),
    day = day(date),
    temp_c = temp * 47 - 8
  )

## Audit Missing Hours Before Averaging (Implicit Missing Values) ----
# 731 days * 24 hours = 17,544 possible hours, but the file has 17,379 rows.
nrow(df)
731 * 24

all_hours <- tibble(ts = seq(min(df$ts, na.rm = TRUE), max(df$ts, na.rm = TRUE), by = "1 hour"))
missing_hours <- all_hours |>
  anti_join(df, by = "ts")

nrow(missing_hours)  # 165 missing hours (Hurricane Sandy, winter storms, 3-4 a.m. zeros)
missing_hours |>
  count(day = as_date(ts), sort = TRUE) |>
  head(10)

## Average Monthly Bike Rentals (Pooled vs. Trend & Seasonality Over Time) ----
# Pooled across 2011 and 2012 (hides 63% year-over-year growth!)
avg_monthly_rentals <- df |>
  group_by(month) |>
  summarise(avg_cnt = mean(cnt))

ggplot(avg_monthly_rentals, aes(x = factor(month), y = avg_cnt)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "Average Monthly Bike Rentals (2011-2012 Pooled)",
       x = "Month",
       y = "Average Hourly Rentals") +
  theme_minimal()

# Separating 2011 vs. 2012 using floor_date() reveals BOTH trend and seasonality
df |>
  group_by(year) |>
  summarise(avg_cnt = mean(cnt))

monthly_series <- df |>
  mutate(month_start = floor_date(date, "month")) |>
  group_by(month_start) |>
  summarise(avg_cnt = mean(cnt))

ggplot(monthly_series, aes(x = month_start, y = avg_cnt)) +
  geom_line(color = "steelblue", linewidth = 0.9) +
  geom_point(color = "steelblue") +
  labs(title = "Capital Bikeshare Grew 63% From 2011 to 2012 Alongside Strong Seasonality",
       subtitle = "Average hourly bike rentals by month (Washington, D.C.)",
       x = "Month",
       y = "Average Hourly Rentals") +
  theme_minimal()

## Average Hourly Bike Rentals: Casual vs. Registered Users ----
avg_hourly_rentals <- df |>
  group_by(hr) |>
  summarise(
    avg_casual = mean(casual),
    avg_registered = mean(registered)
  )

ggplot(avg_hourly_rentals, aes(x = hr)) +
  geom_line(aes(y = avg_casual, color = "Casual")) +
  geom_line(aes(y = avg_registered, color = "Registered")) +
  labs(title = "Average Hourly Bike Rentals by User Type",
       x = "Hour of Day (0-23)",
       y = "Average Count of Rentals") +
  scale_color_manual(values = c("Casual" = "blue", "Registered" = "red")) +
  theme_minimal() +
  theme(legend.title = element_blank())

# Splitting by workingday shows commuter peaks vs. weekend leisure curves clearly
avg_hourly_workday <- df |>
  mutate(day_type = ifelse(workingday == 1, "Working Day", "Weekend / Holiday")) |>
  group_by(day_type, hr) |>
  summarise(
    avg_casual = mean(casual),
    avg_registered = mean(registered),
    .groups = "drop"
  )

ggplot(avg_hourly_workday, aes(x = hr)) +
  geom_line(aes(y = avg_casual, color = "Casual")) +
  geom_line(aes(y = avg_registered, color = "Registered")) +
  facet_wrap(~ day_type) +
  labs(title = "Registered Commuter Peaks Disappear on Weekends and Holidays",
       x = "Hour of Day (0-23)",
       y = "Average Count of Rentals") +
  scale_color_manual(values = c("Casual" = "blue", "Registered" = "red")) +
  theme_minimal() +
  theme(legend.title = element_blank())

## Average Bike Rentals by Season ----
avg_seasonal_rentals <- df |>
  group_by(season) |>
  summarise(avg_cnt = mean(cnt))

ggplot(avg_seasonal_rentals, aes(x = factor(season), y = avg_cnt)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "Average Hourly Bike Rentals by Season",
       x = "Season",
       y = "Average Count of Rentals") +
  scale_x_discrete(labels = c("1" = "Winter", "2" = "Spring", "3" = "Summer", "4" = "Fall")) +
  theme_minimal()

## Temperature vs. Bike Rentals by Hour and Year (Real °C) ----
ggplot(df, aes(x = temp_c, y = cnt, color = factor(year))) +
  geom_point(alpha = 0.2) +
  geom_smooth(method = "loess", se = FALSE) +
  facet_wrap(~ hr, ncol = 4) +
  labs(title = "Bike Rentals vs. Temperature by Hour and Year",
       x = "Temperature (°C)",
       y = "Hourly Rentals (cnt)",
       color = "Year") +
  theme_minimal()
