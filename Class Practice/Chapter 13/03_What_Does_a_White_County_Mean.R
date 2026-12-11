# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 13 (Sections 13.3.3-13.4) · Map: What Does a White County Mean?
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter.
#  - The book's map code from §13.3.3 is already typed for you.
#    Checking what the maps leave out is the lesson.
#  - PREDICT: write your guess on the blank BEFORE you run the code.
#  - TODO: write the code in the space under the comment.
#  - QUESTION: answer as a comment, in your own words.
#
#
# Name: ______________________   Date: ______________
# =====================================================================

# ---- DO THIS NOW: the maps package -----------------------------------
# map_data() needs the maps package, which the tidyverse does not
# install. Run the next line. If it stops with an error, run
# install.packages("maps") once, then run it again.
if (!requireNamespace("maps", quietly = TRUE)) stop("Run install.packages(\"maps\") first.")

# ---- Setup -----------------------------------------------------------
library(dplyr)
library(ggplot2)

# Start the big download first: EPA daily carbon monoxide readings for
# every US monitor, 2023 (30 MB, about 90,000 rows). It can take a
# minute on class Wi-Fi.
us_co <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2013/daily_42101_2023.csv")

# The Florida readings from the book (small).
fl_co <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2012/FL_CO_MIN_D.csv")


# =====================================================================
# PART 1 · A MAP IS A PILE OF POINTS  (§13.3.3.1-13.3.3.2)
# =====================================================================
# Already typed for you: the book's county outlines, renamed.
florida_map <- map_data("county", region = "florida") |>
  rename(County.Name = subregion, Longitude = long, Latitude = lat)
head(florida_map)

# TODO 1.1  How many rows (corner points)? How many counties?
# nrow() and n_distinct(florida_map$County.Name).




# Already typed for you: the book's map of Florida.
ggplot(florida_map, aes(x = Longitude, y = Latitude, group = group)) +
  geom_polygon(fill = "lightgray", color = "black") +
  coord_quickmap()

# PREDICT 1.2  Delete group = group. What will the map look like?
#   ______
# TODO 1.3  Copy the map, delete group = group, run it.




# =====================================================================
# PART 2 · SEVEN COUNTIES, ZERO MATCHES  (§13.3.3.3)
# =====================================================================
# Already typed for you: the book's average CO for each county.
co_by_county <- fl_co |>
  group_by(County.Name) |>
  summarise(Avg.CO = mean(Arithmetic.Mean, na.rm = TRUE))
co_by_county

# PREDICT 2.1  How many of these 7 counties will find a match in
# florida_map?   ______

# TODO 2.2  Week 9's tool. Which counties have NO match?
# co_by_county |> anti_join(florida_map, join_by(County.Name))




# TODO 2.3  Fix it: mutate(County.Name = tolower(County.Name)), then run
# the anti_join() again.




# The rule: before you join on names, anti_join() first. Zero rows
# back means every name matched.


# =====================================================================
# PART 3 · WHAT DOES WHITE MEAN?  (§13.3.3.4-13.3.3.5)
# =====================================================================
# Already typed for you: the book's join. It keeps every map row and
# adds Avg.CO where a county matched (it needs TODO 2.3 first).
co_map <- florida_map |> left_join(co_by_county, join_by(County.Name))

# Already typed for you: the book's map.
ggplot(co_map, aes(x = Longitude, y = Latitude, group = group, fill = Avg.CO)) +
  geom_polygon(color = "black") +
  scale_fill_viridis_c(option = "plasma", na.value = "white", name = "Avg.CO") +
  labs(title = "Overall Average CO Levels in Florida by County",
       x = "Longitude", y = "Latitude") +
  theme_minimal() +
  coord_quickmap()

# QUESTION 3.1  Which Florida counties have the cleanest air?
#

# TODO 3.2  How many counties have data? Count the counties in co_map
# whose Avg.CO is not NA.




# TODO 3.3  What is behind each colored county? For each county in
# fl_co: how many cities, and how many days?
#   fl_co |> group_by(County.Name) |>
#     summarise(cities = n_distinct(City.Name), days = n_distinct(Date.Local))




# TODO 3.4  Fix the map. Copy it and change:
#   na.value = "gray85", name = "CO (ppm)"
#   title    = how much of Florida is measured
#   caption  = "Gray: no monitor. Source: EPA, Jan-Jul 2023"




# The rule: a blank area on a map needs a legend entry. Unmeasured is
# not the same as zero.


# =====================================================================
# PART 4 · HOW MANY PLACES IN ARKANSAS WERE MEASURED?
# =====================================================================
# Already typed for you: the book's US map, as printed in §13.3.3.5.
us_map <- map_data("state")
co_by_state <- us_co |>
  group_by(State.Name) |>
  summarise(Avg.CO = mean(Arithmetic.Mean, na.rm = TRUE)) |>
  mutate(State.Name = tolower(State.Name)) |>
  filter(!State.Name %in% c("alaska", "hawaii", "puerto rico"))
us_map <- us_map |> rename(State.Name = region, Longitude = long, Latitude = lat)
co_map_us <- us_map |> left_join(co_by_state, join_by(State.Name))

ggplot(co_map_us, aes(x = Longitude, y = Latitude, group = group, fill = Avg.CO)) +
  geom_polygon(color = "black") +
  scale_fill_viridis_c(option = "plasma", na.value = "white", name = "Avg.CO") +
  labs(title = "Overall Average CO Levels by State",
       x = "Longitude", y = "Latitude") +
  theme_minimal() +
  coord_quickmap()

# TODO 4.1  The book says Arkansas is highest. Check the top of the
# list: co_by_state |> arrange(desc(Avg.CO))




# PREDICT 4.2  How many monitors does Arkansas have?   ______

# TODO 4.3  Monitors per state. A monitor is one County.Code + Site.Num:
#   monitors <- us_co |> group_by(State.Name) |>
#     summarise(monitors = n_distinct(paste(County.Code, Site.Num)),
#               Avg.CO = mean(Arithmetic.Mean)) |>
#     arrange(desc(Avg.CO))
# Print it, then count(monitors, monitors) for how many states have 1, 2, ...




# TODO 4.4  Where is it? And what is behind Georgia's 0.449?
# For each, group by County.Name and City.Name and average.




# TODO 4.5  Which states on the map have NO data? anti_join the other
# way round: us_map |> distinct(State.Name) |>
#   anti_join(co_by_state, join_by(State.Name))




# QUESTION 4.6  Finish the sentence honestly: "Arkansas has the
# highest CO levels" really means...
#

# The rule: color an area only when the data describes the area. When
# it describes points, draw the points.


# =====================================================================
# PART 5 · YOUR TURN: DRAW THE MONITORS, NOT THE STATES
# =====================================================================
# TODO 5.1  One row per monitor, with its location and average:
#   sites <- us_co |>
#     filter(!State.Name %in% c("Alaska", "Hawaii", "Puerto Rico")) |>
#     group_by(State.Name, County.Code, Site.Num, Latitude, Longitude) |>
#     summarise(Avg.CO = mean(Arithmetic.Mean), .groups = "drop")
# How many monitors? nrow(sites)




# TODO 5.2  Two layers, each with its own data (Monday's technique):
#  1. geom_polygon(data = us_map, aes(Longitude, Latitude, group = group),
#                  fill = "gray95", color = "gray60", linewidth = 0.2)
#  2. geom_point(data = sites, aes(Longitude, Latitude, color = Avg.CO))
# Then scale_color_viridis_c(option = "plasma", name = "CO (ppm)"),
# coord_quickmap(), theme_void(), and a title that states what you see.




# QUESTION 5.3  Where are the monitors thin? What was the state map
# doing there?
#

# FINISHED EARLY?  Highlight the North Little Rock monitor in red and
# annotate it (Monday's annotate()).




# =====================================================================
# PART 6 · AI SECTION AND YOUR WORKING DRAFT
# =====================================================================
# §13.4 warns that AI often fails at map CODE. Today the code ran, and
# the problems were in the join and the blanks. If you ask an AI for a
# map, ask the follow-up too: "How many observations are behind each
# color, and which areas have none?"
#
# For the working draft, three rules for every chart:
#  1. A title that states the finding.
#  2. The point or group the text discusses, highlighted.
#  3. A caption that says what is missing.


# =====================================================================
# QUICK REFERENCE
# =====================================================================
# map_data("state") / map_data("county", region = "florida")
# aes(long, lat, group = group) + geom_polygon()   group = one shape each
# coord_quickmap()                     keep the map's proportions
# anti_join(x, y, join_by(key))        rows of x with no match in y
# mutate(key = tolower(key))           make the names match first
# left_join(map, data, join_by(key))   keep every map row
# scale_fill_viridis_c(na.value = "gray85")   show "no data" as gray
# n_distinct(paste(County.Code, Site.Num))     count monitors
# geom_point(data = sites, aes(Longitude, Latitude))   points on a map
# theme_void()                         drop axes and grid on a map
# =====================================================================
