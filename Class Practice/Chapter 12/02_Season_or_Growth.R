# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 12 (Sections 12.10-12.11) · Season or Growth? (Capital Bikeshare)
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter.
#  - The book's code from §12.10 and the AI's code from §12.11 are
#    already typed for you. Checking them is the lesson.
#  - PREDICT: write your guess on the blank BEFORE you run the code.
#  - TODO: write the code in the space under the comment.
#  - QUESTION: answer as a comment, in your own words.
#
#
# Name: ______________________   Date: ______________
# =====================================================================

# ---- Setup -----------------------------------------------------------
library(lubridate)
library(dplyr)
library(tidyr)
library(ggplot2)

# The bike-share data from §12.10.1: Capital Bikeshare, Washington,
# D.C., one row per hour, 2011 and 2012. No internet? Use the second
# line with the local CSV from Book Code/.
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2012/hour.csv")
# df <- read.csv("hour.csv")


# =====================================================================
# PART 1 · HOW MANY ROWS SHOULD THERE BE?
# =====================================================================
# PREDICT 1.1  One row per hour, for all of 2011 and 2012. How many rows
# should the file have?   ______

# TODO 1.2  Check: nrow(df), and 731 * 24.




# TODO 1.3  What class is the dteday column? Use class(df$dteday).





# =====================================================================
# PART 2 · FIND THE HOLES
# =====================================================================
# The book parses dteday with ymd() (§12.10.2). Already typed for you:
df <- df |> mutate(datetime = ymd(dteday))

# TODO 2.1  What class is datetime? And what hours does it hold? Try
# class(df$datetime) and table(hour(df$datetime)).




# TODO 2.2  Build a real timestamp. Glue the day and the hour together
# and parse them with ymd_h(), in the local time zone:
#   df <- df |> mutate(ts = ymd_h(paste(dteday, hr), tz = "America/New_York"))
# Then look at head(df$ts).




# Already typed for you: every hour that SHOULD be in the file.
all_hours <- tibble(ts = seq(min(df$ts), max(df$ts), by = "1 hour"))
nrow(all_hours)

# TODO 2.3  Which hours are missing? Use Week 9's tool:
# missing <- all_hours |> anti_join(df, by = "ts"), then nrow(missing).




# TODO 2.4  Which days lose the most hours? Count them:
# missing |> count(day = as_date(ts), sort = TRUE)




# Already typed for you: the missing hours by hour of the day.
table(hour(missing$ts))

# TODO 2.5  What is the smallest number of rentals in any hour that IS
# in the file? Use min(df$cnt).




# QUESTION 2.6  Most missing hours are 2-5 a.m. Others are hurricane
# days. Should a missing hour count as 0 rentals, or as unknown?
#

# Already typed for you: the overall hourly average, left out vs filled
# with 0. complete() adds the missing hours.
mean(df$cnt)
df |> select(datetime, hr, cnt) |>
  complete(datetime, hr = 0:23, fill = list(cnt = 0)) |>
  summarise(mean_with_zeros = mean(cnt))

# The rule: before you average over time, count the rows you should
# have. A gap is an event, and you decide whether it means 0 or unknown.


# =====================================================================
# PART 3 · THE BOOK'S MONTHLY CHART  (§12.10.2–12.10.3.1)
# =====================================================================
# Already typed for you: the book's code, as printed.
df <- df |>
  mutate(year = year(datetime),
         month = month(datetime),
         day = day(datetime))

avg_monthly_rentals <- df %>%
  group_by(month) %>%
  summarise(avg_cnt = mean(cnt))

ggplot(avg_monthly_rentals, aes(x = factor(month), y = avg_cnt)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "Average Monthly Bike Rentals",
       x = "Month", y = "Average Count of Rentals")

# TODO 3.1  Print avg_monthly_rentals. Which month is the busiest?




# QUESTION 3.2  Each bar is an average. An average over what?
#


# =====================================================================
# PART 4 · SPLIT IT BY YEAR
# =====================================================================
# PREDICT 4.1  Was 2012 busier, quieter, or about the same as 2011?
#   ______

# TODO 4.2  Average cnt by year AND month. group_by(year, month), then
# summarise(avg_cnt = mean(cnt)). Call it by_year.




# Already typed for you: one row per month, one column per year, and
# the ratio 2012 / 2011.
by_year |>
  pivot_wider(names_from = year, values_from = avg_cnt) |>
  mutate(ratio = round(`2012` / `2011`, 2))

# TODO 4.3  The whole year: df |> group_by(year) |> summarise(avg = mean(cnt))




# QUESTION 4.4  January 2012 averaged 130.6 rentals an hour. Which
# month of 2011 was about as busy?
#

# TODO 4.5  Draw all 24 months as ONE line. Wednesday's floor_date()
# turns each date into the 1st of its month:
#   monthly <- df |>
#     mutate(month_start = floor_date(datetime, "month")) |>
#     group_by(month_start) |>
#     summarise(avg_cnt = mean(cnt))




# Already typed for you: the line chart.
ggplot(monthly, aes(x = month_start, y = avg_cnt)) +
  geom_line(color = "steelblue") +
  geom_point(color = "steelblue") +
  labs(title = "Average Hourly Rentals, Month by Month",
       x = NULL, y = "Average rentals per hour")

# QUESTION 4.6  The chapter's introduction names trends and
# seasonality. Point to each one on this chart.
#

# The rule: averaging by month of the year assumes every year is the
# same year. Plot the timeline first, then decide whether you can pool.


# =====================================================================
# PART 5 · COMMUTERS AND VISITORS  (§12.10.3.2)
# =====================================================================
# Already typed for you: the book's chart. Look at its title and its
# x-axis label, then at the code.
avg_daily_rentals <- df %>%
  group_by(hr) %>%
  summarise(avg_casual = mean(casual),
            avg_registered = mean(registered))
ggplot(avg_daily_rentals, aes(x = hr)) +
  geom_line(aes(y = avg_casual, color = "Casual")) +
  geom_line(aes(y = avg_registered, color = "Registered")) +
  labs(title = "Average Daily Bike Rentals",
       x = "Date",
       y = "Average Count of Rentals") +
  scale_color_manual(values = c("Casual" = "blue", "Registered" = "red")) +
  theme(legend.title = element_blank())

# QUESTION 5.1  The title says "Daily" and the axis says "Date". What
# is really on the x-axis?
#

# TODO 5.2  Split registered riders by working day. Group by
# workingday and hr, average registered, and keep hr 8, 13 and 17:
#   df |> group_by(workingday, hr) |>
#     summarise(avg_registered = mean(registered), .groups = "drop") |>
#     filter(hr %in% c(8, 13, 17))




# The rule: an average curve can hide two different groups. Name the
# time unit on the axis.


# =====================================================================
# PART 6 · AI SECTION: IT ANSWERED THE QUESTION IT WAS ASKED (§12.11)
# =====================================================================
# Already typed for you: Copilot's plot from §12.11, as printed in the
# book. It takes a few seconds: 17,379 points in 24 panels.
df %>%
  ggplot(aes(x = temp, y = cnt)) +
  geom_point(alpha = 0.5, color = "steelblue") +
  geom_smooth(method = "loess", se = FALSE, color = "firebrick") +
  facet_wrap(~ hr, ncol = 4) +
  labs(title = "Bike Rentals vs Temperature by Hour",
       x = "Temperature (normalized)",
       y = "Bike Rentals Count (cnt)") +
  theme_minimal()

# TODO 6.1  temp runs from 0 to 1. Check with range(df$temp). The data's
# documentation says degrees C = temp * 47 - 8. Make a temp_c column
# and check its range.




# Already typed for you: temperature in 10-degree bands.
df <- df |> mutate(band = cut(temp_c, breaks = c(-10, 0, 10, 20, 30, 40)))

# TODO 6.2  Average cnt by band AND year. Is the year hiding in the AI's
# plot too?




# TODO 6.3  Copy the AI's plot and add color = factor(yr) inside aes().
# (Delete color = "steelblue" from geom_point.) Change the x label to
# degrees, using x = temp_c.




# Already typed for you: 5 p.m. on working days, by band.
df |>
  filter(hr == 17, workingday == 1) |>
  group_by(band) |>
  summarise(avg_cnt = round(mean(cnt)), hours = n())

# QUESTION 6.4  What happens above 30 degrees? What would you ask the
# AI next?
#

# The rule: an AI answers the question in the prompt. If the data has a
# time structure, the prompt has to say so.


# =====================================================================
# PART 7 · YOUR PROJECT'S DATES
# =====================================================================
# For the Chapter 12 discussion: does your project dataset have a date
# column?
#  1. How many rows SHOULD it have if nothing were missing? Count them.
#  2. Name one gap. Does it mean 0, unknown, or closed?
#  3. Plot it over time BEFORE you average by month or season.


# =====================================================================
# QUICK REFERENCE
# =====================================================================
# ymd(x)                                   Date only: no hours
# ymd_h(paste(day, hr), tz = "...")        a real hourly timestamp
# seq(start, end, by = "1 hour")           every hour that should exist
# anti_join(all, have, by = "ts")          rows in all but not in have
# complete(day, hr = 0:23, fill = ...)     add the missing rows
# floor_date(x, "month")                   1st of the month
# group_by(year, month)                    keep the years apart
# pivot_wider(names_from, values_from)     one column per year
# cut(x, breaks = c(...))                  numbers into bands
# aes(color = factor(yr))                  split a plot by year
# =====================================================================
