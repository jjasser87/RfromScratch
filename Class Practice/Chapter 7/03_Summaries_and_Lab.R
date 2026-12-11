# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 7 (Sections 7.7-7.8) · Summaries, group_by, and Lab
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#   Part A (about 20 min) we do together. Part B is Lab 6 - you work
#   on your own or with a neighbour.
#
#   Name: ______________________    Date: ______________
# =====================================================================

library(dplyr)
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")
df <- df |> rename(FinalBoss = FBoss)    # Wednesday's rename, redone
# (Offline fallback: df <- read.csv("RPG.csv"), then the rename line)


# =====================================================================
# PART A - Summaries
# =====================================================================

# ---------------------------------------------------------------------
# 1. summarize() - collapse many rows into ONE   (§7.7.1)
# ---------------------------------------------------------------------

# TODO A.1  Average Level of all 1000 characters. Call it AvgLevel.


# TODO A.2  Same, plus MedianMagic = median(Magic), in one summarize().


# TODO A.3  Leave the name off once: summarize(mean(Level))
#           Look at the column header you get. Name your summaries.


# TODO A.4  n() counts rows. It takes no argument.
#           summarize(Characters = n())



# ---------------------------------------------------------------------
# 2. group_by() + summarize() - one answer PER GROUP   (§7.7.2)
# ---------------------------------------------------------------------
# Monday's question: the average Level for all six classes.

# TODO A.5  group_by(Class), and then summarize AvgLevel = mean(Level).


# TODO A.6  Last week's boss_rate() function, for all six classes at
#           once. group_by(Class), then summarize
#           rate = mean(FinalBoss), Characters = n()
#           (TRUE counts as 1, FALSE as 0.)
# Which class has the lowest rate? ________


# TODO A.7  Wednesday's question: which class is strongest overall?
#           Start from df, mutate AvgAttr (the four attributes / 4),
#           group_by(Class), summarize MeanAvg = mean(AvgAttr), and
#           arrange(desc(MeanAvg)).
# Gap between the strongest and the weakest class: ________
# Remember Lab 4: every class is high on TWO attributes and low on the
# other two. Averaged together, they all land near 50.


# ---------------------------------------------------------------------
# 3. Everything at once   (§7.8)
# ---------------------------------------------------------------------
# The question from §7.8: among characters above Level 50, which
# classes beat the final boss WITHOUT relying on Physical strength
# (average Physical under 50)?
#
# Already typed for you, exactly as printed in the book. Seven verbs
# is a lot of typing, and the typing is not the lesson - READING it is.
# (.groups = "drop" hands back a plain table after grouping by two
# columns. Leave it off and dplyr prints a message and keeps the
# result grouped by Class.)

df |>
  filter(Level > 50) |>
  select(Level, Class, Physical, FBoss = FinalBoss) |>
  group_by(Class, FBoss) |>
  summarize(AvgPhysical = mean(Physical), .groups = "drop") |>
  mutate(PhysDep = ifelse(AvgPhysical < 50, "No", "Yes")) |>
  filter(PhysDep == "No", FBoss == "True") |>
  arrange(desc(AvgPhysical))

# TODO A.8  The book says this finds two classes. How many rows did
#           you get? ________
#           No error. No warning. Just an empty table.

# TODO A.9  Debug it the way professionals do: run the pipeline one
#           step at a time. Select from `df |>` down to the END of the
#           mutate() line (leave off its trailing |>) and run just
#           that. What TYPE is the FBoss column (the <...> under its
#           name)? ________
#           Then type and run:  TRUE == "True"


# TODO A.10 Copy the pipeline into the space below and fix the second
#           filter() so it compares FBoss to TRUE (no quotes).
#           Which classes come out? ________ and ________



# LESSON: a filter that matches nothing is not an error. When a
# pipeline gives you nothing, run it one line at a time and look.


# =====================================================================
# PART B - LAB 6: A dataset with holes in it   (~23 minutes)
# =====================================================================
# RULES - read these before you start
#   * Graded on COMPLETION, in class. Wrong answers cost nothing.
#     Finish most of it and you have the credit.
#   * You may use the R Script Grader to find an error in your own
#     code; no other AI assistant is permitted during lab.
#   * Save your completed lab script when finished. Unfinished work is
#     due end of day.
#
# THE DATA: starwars comes WITH dplyr - no download. 87 characters from
# the films. Unlike RPG, it has MISSING values (NA), like almost every
# real dataset - including the one your group just proposed.

glimpse(starwars)    # one line per column: its name, type, first values
# The last three columns (films, vehicles, starships) are LISTS - each
# cell holds several values. No task uses them; ignore them.

# ---------------------------------------------------------------------
# TASK 1 - Find the droids   (~4 min)
# ---------------------------------------------------------------------
# TODO B.1  Start from starwars. Keep the rows whose species is
#           "Droid", and then keep only the name, height and mass
#           columns. How many droids? ________
#           Which droid has NA for BOTH height and mass? ________



# ---------------------------------------------------------------------
# TASK 2 - The five heaviest characters   (~4 min)
# ---------------------------------------------------------------------
# TODO B.2  Sort starwars by mass, heaviest first, keep name, species
#           and mass, and then keep rows 1 to 5.
#           Who is first, and by how much? ________



# ---------------------------------------------------------------------
# TASK 3 - PREDICT FIRST: three ways to be wrong   (~6 min)
# ---------------------------------------------------------------------
# Write your prediction on each PREDICT line BEFORE you run anything.
# One of these fails loudly. Two of them give you a wrong-looking or
# wrong answer with no complaint at all.

# (a) The average height of all 87 characters:
starwars |> summarize(avg_height = mean(height))
# PREDICT: ________      ACTUAL: ________

# (b) There are 35 Humans among the 87 characters, so this should be 52:
starwars |> filter(species != "Human") |> nrow()
# PREDICT: ________      ACTUAL: ________

# (c) Delete the # and run:
# starwars |> filter(species = "Droid")
# PREDICT: ________      ACTUAL: ________

# TODO B.3  Fix (a): add na.rm = TRUE inside mean(). New answer: ______


# TODO B.4  Explain (b). Run: sum(is.na(starwars$species))
#           Where did the missing characters go? __________________


# ---------------------------------------------------------------------
# TASK 4 - One pipeline, five verbs   (~9 min)
# ---------------------------------------------------------------------
# TODO B.5  Build this one step at a time, running after each line:
#   start from starwars
#   group by species
#   summarize: n = n(), and avg_height = mean(height, na.rm = TRUE)
#   keep only species with at least 2 characters (n >= 2)
#   sort by avg_height, tallest first
#
#   How many species are left? ________
#   Tallest species on average: ________   Shortest: ________
#   One row has no species name at all. What does it show? ________



# ---------------------------------------------------------------------
# FINISHED EARLY?
# ---------------------------------------------------------------------
# E.1  Fix Task 3(b) so it counts the characters with no species too.
#      Hint:  species != "Human" | is.na(species)   -> should give 52.
#
# E.2  Use mutate() to add bmi = mass / (height / 100)^2, sort by bmi
#      highest first, and keep name, species, height, mass, bmi.
#      One character is off the chart. Who, and what is their bmi?
#
# E.3  Which homeworld has the most characters? group_by(homeworld),
#      summarize n = n(), arrange(desc(n)). Is NA on the list?
#
# E.4  PREDICT, then run. How many ROWS does each give?
#        starwars |> group_by(species) |> summarize(n = n())
#        starwars |> group_by(species) |> mutate(n = n())
#      summarize() collapses each group to one row; mutate() keeps
#      every row and writes the group's answer onto each one.

# ---------------------------------------------------------------------
# QUICK REFERENCE - Chapter 7
#   filter()  rows by test        slice()     rows by position
#   arrange() sort rows           select()    keep columns
#   rename()  rename columns      mutate()    add columns
#   summarize() collapse          group_by()  ... per group
#   n()  count rows               %in%        match a list
#   mean(x, na.rm = TRUE)   skip missing values
#   is.na(x)                TRUE where x is missing
#   == on NA gives NA, and filter() DROPS NA rows without telling you
# =====================================================================
