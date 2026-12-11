# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 12 (Sections 12.2-12.9) · A Date Is a Decision (lubridate)
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter.
#  - PREDICT: write your guess on the blank BEFORE you run the code.
#  - TODO: write the code in the space under the comment.
#  - QUESTION: answer as a comment, in your own words.
#  - Today is about where dates go wrong WITHOUT an error. Read every
#    output, not just the ones that turn red.
#
# DO THIS NOW: run library(lubridate) below. If you see
#   Error in library(lubridate) : there is no package called 'lubridate'
# raise your hand right away, then run install.packages("tidyverse").
#
#
# Name: ______________________   Date: ______________
# =====================================================================

# ---- Setup -----------------------------------------------------------
library(lubridate)   # part of the tidyverse (§12.2)


# =====================================================================
# PART 1 · HOW LONG WAS SUNDAY?
# =====================================================================
# PREDICT 1.1  How many hours were there in Sunday, November 1, 2026?
#   ______

# Already typed for you. Run it. We come back to WHY in Part 5.
sun <- ymd("2026-11-01", tz = "America/New_York")
mon <- ymd("2026-11-02", tz = "America/New_York")
interval(sun, mon) / dhours(1)

# TODO 1.2  Do the same for Sunday, March 8, 2026, when the clocks went
# FORWARD. Start at ymd("2026-03-08", tz = "America/New_York") and end
# at ymd("2026-03-09", tz = "America/New_York").





# =====================================================================
# PART 2 · A DATE IS A STRING UNTIL YOU PARSE IT  (§12.4–12.5)
# =====================================================================
# TODO 2.1  What class is "2026-11-04"? Use class().




# PREDICT 2.2  Is "11/4/2026" < "2/1/2026" TRUE or FALSE?   ______

# TODO 2.3  Run it. Then compare the PARSED dates:
# mdy("11/4/2026") < mdy("2/1/2026")




# TODO 2.4  Parse "2026-11-04" with ymd() and check its class.




# Already typed for you: once it is a Date, R can pull out the pieces
# (§12.5). label = TRUE gives names instead of numbers.
class_day <- ymd("2026-11-04")
year(class_day)
month(class_day)
day(class_day)
month(class_day, label = TRUE)

# TODO 2.5  What day of the week is November 4, 2026? Use
# wday(class_day, label = TRUE). Then try it without label = TRUE.




# The rule: a date is text until you parse it. Text sorts as text.


# =====================================================================
# PART 3 · WHICH DAY IS 03/04?  (§12.4)
# =====================================================================
# PREDICT 3.1  mdy("03/04/2026") and dmy("03/04/2026"). Same date?
#   ______

# TODO 3.2  Run both.




# QUESTION 3.3  Which one is right? How would you find out?
#

# TODO 3.4  Now parse a string that CANNOT be month-first:
# mdy("13/04/2026"). Read the whole output.




# PREDICT 3.5  Base R has its own function, as.Date(). What will
# as.Date("11/04/2026") give?   ______

# Already typed for you. Run it, then look at the year.
as.Date("11/04/2026")
year(as.Date("11/04/2026"))

# TODO 3.6  A column with mixed formats. Run
# mdy(c("11/04/2026", "2026-11-04", "Nov 4, 2026"))




# Already typed for you: parse_date_time() tries each order you list.
parse_date_time(c("2026-11-04", "11/04/2026", "4 Nov 2026"),
                orders = c("ymd", "mdy", "dmy"))

# The rule: the function name is where you state the order. Check the
# source before you pick mdy() or dmy(), and read the warnings.


# =====================================================================
# PART 4 · WHAT IS ONE MONTH AFTER JANUARY 31?  (§12.6–12.7)
# =====================================================================
# QUESTION 4.1  Before any code: one month after January 31 is ...?
# Write your answer, then a classmate's if it is different.
#

# TODO 4.2  Add a period of one month: ymd("2026-01-31") + months(1)




# TODO 4.3  Now use %m+%, which stops at the end of the month instead:
# ymd("2026-01-31") %m+% months(1)




# Already typed for you: base R's seq() rolls over into the next month.
seq(ymd("2026-01-31"), by = "1 month", length.out = 4)

# TODO 4.4  Four monthly dates from January 31 both ways:
# ymd("2026-01-31") + months(0:3)   and   ymd("2026-01-31") %m+% months(0:3)




# Already typed for you: the book's own example from §12.7. The book
# PRINTS a period of 1 year, 2 months and 3 days ...
dt <- ymd_hms("2023-12-31 23:59:59")
period(year = 1, months = 2, days = 3)

# TODO 4.5  ... then ADDS a different one, with months = 3. Add both
# periods to dt and compare.




# QUESTION 4.6  Rent due on the 31st. A 30-day free trial. A "monthly"
# report. Which of the three answers does each one want?
#

# The rule: a month is not a fixed length. Decide what "one month later"
# means for your question, then pick +, %m+% or a number of days.


# =====================================================================
# PART 5 · CALENDAR TIME AND STOPWATCH TIME  (§12.7)
# =====================================================================
# A PERIOD (hours(), days(), months()) moves the clock on the wall.
# A DURATION (dhours(), ddays()) counts seconds on a stopwatch.

# Already typed for you: 12:30 a.m. last Sunday, before the clocks
# went back.
start <- ymd_hms("2026-11-01 00:30:00", tz = "America/New_York")
start

# PREDICT 5.1  start + hours(2) and start + dhours(2). Same time?
#   ______

# TODO 5.2  Run both.




# TODO 5.3  Back to Part 1's sun. Add days(1) and ddays(1).




# Already typed for you: 1:30 a.m. on March 8, plus one clock hour.
ymd_hms("2026-03-08 01:30:00", tz = "America/New_York") + hours(1)

# QUESTION 5.4  Why NA?
#

# TODO 5.5  One year as a duration: ymd("2025-01-01") + dyears(1).
# Then as a period: ymd("2025-01-01") + years(1).




# The rule: periods follow the calendar, durations follow the stopwatch.
# "Same time tomorrow" is a period. "How long did it take" is a duration.


# =====================================================================
# PART 6 · SAME MOMENT, DIFFERENT CLOCK  (§12.8)
# =====================================================================
# Already typed for you: our class time, parsed WITHOUT a time zone.
x <- ymd_hms("2026-11-04 10:00:00")
x

# TODO 6.1  Which time zone did R assume? Use tz(x).




# TODO 6.2  Try both: with_tz(x, "America/New_York") and
# force_tz(x, "America/New_York").




# QUESTION 6.3  One of them kept the moment and changed the clock. The
# other kept the clock and changed the moment. Which is which?
#

# The rule: if a timestamp came from a local clock, give it the local
# time zone when you parse it: ymd_hms(..., tz = "America/New_York").


# =====================================================================
# PART 7 · FOR FRIDAY
# =====================================================================
# Already typed for you: floor_date() rounds a date down (§12.9).
# Friday uses it to turn every day into "its month".
floor_date(ymd("2026-11-04"), "month")
floor_date(ymd("2026-11-04"), "week")

# QUESTION 7.1  The book says September is the busiest month for bike
# rentals in Washington, D.C. What would you want to check first?
#


# =====================================================================
# QUICK REFERENCE
# =====================================================================
# ymd() mdy() dmy()               parse; the name states the order
# ymd_hms(x, tz = "...")          parse a timestamp in a time zone
# parse_date_time(x, orders = )   several formats in one column
# year() month() day() wday()     pull out a piece; label = TRUE for names
# + months(1)                     period; NA if the date doesn't exist
# %m+% months(1)                  period that stops at the month's end
# hours() days() years()          periods: follow the calendar
# dhours() ddays() dyears()       durations: follow the stopwatch
# interval(a, b) / dhours(1)      how many hours between a and b
# with_tz(x, tz)                  same moment, another clock
# force_tz(x, tz)                 same clock reading, another moment
# floor_date(x, "month")          round down to the 1st of the month
# =====================================================================
