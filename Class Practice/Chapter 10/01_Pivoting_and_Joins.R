# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 10 (Sections 10.3-10.4.4) · Pivoting and Joins
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter. Do NOT click Source: some lines are supposed to
#    give a warning, and reading that warning is the lesson.
#  - Every table we experiment with is already typed for you. Typing
#    data is not the lesson; deciding what to do with it is.
#  - PREDICT: write your guess on the blank BEFORE you run the code.
#  - TODO: write the code in the space under the comment.
#  - QUESTION: answer as a comment, in your own words.
#
#
# Name: ______________________   Date: ______________
# =====================================================================

# ---- Setup -----------------------------------------------------------
# tidyr does the pivoting, dplyr does the joins, ggplot2 draws the plots.
# All three came with the tidyverse you installed in Week 4.
# If you see  there is no package called 'tidyr'  raise your hand NOW,
# not twenty minutes from now.
library(dplyr)
library(tidyr)
library(ggplot2)


# =====================================================================
# PART 1 · A GRADEBOOK YOU HAVE SEEN BEFORE
# =====================================================================
# Already typed for you. This is the shape Canvas shows you: one row
# per student, one column per homework.
gradebook <- tibble(
  student = c("Ana", "Ben", "Cleo", "Dev"),
  HW5     = c(48, 41, 50,  0),
  HW6     = c(45, 38, 47, 44),
  HW7     = c(50,  0, 49, 42)
)
gradebook

# QUESTION 1.1  Which of these is easy in this shape, and which one
# stalls?
#   (a) each student's average      (b) each homework's average
#   (c) a box plot of the scores for each homework
#   (d) the homework with the most zeros
#

# The rule: when column NAMES are really VALUES (homework names, years,
# dates), the data is WIDE.

# ---- pivot_longer(): pull the names out of the headers ----------------
# PREDICT 1.2  The gradebook has 4 rows. How many rows will it have
# after pivoting longer?   ______

# TODO 1.3  Pivot the gradebook longer. Take the columns HW5 to HW7, put
# their names in a column called "homework" and their values in a column
# called "score". Save the result as gb_long, print it, and check dim().






# TODO 1.4  Now the box plot works. Plot score (y) for each homework (x)
# with geom_boxplot().




# Already typed for you: one summary per homework. This works because
# "homework" is now a column that group_by() can use.
gb_long |>
  group_by(homework) |>
  summarize(avg = mean(score), zeros = sum(score == 0))

# QUESTION 1.5  Monday's question, back again. Are those zeros earned
# scores, or missing submissions? What do they do to the averages?
#

# ---- The book's iris example (§10.3.1) -------------------------------
# iris is built into R: 150 flowers, four measurements, and Species.
dim(iris)
head(iris)

# PREDICT 1.6  After pivoting the four measurement columns longer, how
# many rows and columns will there be?   ______ rows   ______ columns

# TODO 1.7  Pivot the four measurement columns (Sepal.Length to
# Petal.Width) longer, with names_to = "variable" and
# values_to = "value". Save it as iris_long and check dim().






# Already typed for you: all four measurements in ONE box plot, colored
# by species. This is only possible because iris_long is long.
ggplot(iris_long, aes(x = variable, y = value, fill = Species)) +
  geom_boxplot()

# The rule: LONG means one row per measurement. That is the shape
# ggplot and group_by() want.


# =====================================================================
# PART 2 · WHEN LONG IS THE WRONG SHAPE
# =====================================================================
# QUESTION 2.1  Which shape does each question need, long or wide?
#   (a) "Compare the spread of the four measurements."
#   (b) "Do flowers with longer petals have wider petals?"
#

# TODO 2.2  Use the WIDE iris to draw a scatter plot of Petal.Width (y)
# against Petal.Length (x) with geom_point().




# Already typed for you: how strong is that pattern?
cor(iris$Petal.Length, iris$Petal.Width)

# ---- Try to go back --------------------------------------------------
# PREDICT 2.3  Pivot iris_long back to wide. Do you get the 150 flowers
# back?   ______

# Already typed for you. Expect a warning, and look at what comes back.
iris_long |>
  pivot_wider(names_from = variable, values_from = value)

# TODO 2.4  Fix it by giving every flower an ID BEFORE you pivot longer.
# Start from iris, add  flower = row_number()  with mutate(), pivot the
# four measurements longer (as in TODO 1.7), then pivot_wider() back.
# Save it as iris_back and check nrow().








# The rule: before you pivot longer, make sure every row can be
# identified.


# =====================================================================
# PART 3 · pivot_wider(): COMPARE WITHIN A ROW  (§10.3.2)
# =====================================================================
# Already typed for you: the book's temperature readings, in long form.
temperature_data <- tibble(
  Day         = c("Monday", "Monday", "Monday", "Tuesday", "Tuesday", "Tuesday"),
  Time        = c("Morning", "Noon", "Evening", "Morning", "Noon", "Evening"),
  Temperature = c(68, 75, 70, 67, 76, 71)
)
temperature_data

# TODO 3.1  Pivot it wider: one column per Time, filled with the
# Temperature values. Save it as wide and print it.





# PREDICT 3.2  Which day warmed up more from Morning to Noon?   ______

# TODO 3.3  Add a column  swing = Noon - Morning  to wide.




# TODO 3.4  The gradebook is already wide, so the same trick works. Add
# a column  change = HW7 - HW5.




# QUESTION 3.5  Ben's change is -41 and Dev's is +42. Did Ben get worse
# and Dev get better?
#

# ---- The trap: two readings for the same cell -------------------------
# Already typed for you: someone logged a second Monday Noon reading.
temperature_dup <- temperature_data |>
  add_row(Day = "Monday", Time = "Noon", Temperature = 77)
temperature_dup

# PREDICT 3.6  What will pivot_wider() do with two Monday Noon values?
# ______

# Already typed for you. Expect a warning.
temperature_dup |>
  pivot_wider(names_from = Time, values_from = Temperature)

# Already typed for you: one way out. values_fn = mean averages them.
temperature_dup |>
  pivot_wider(names_from = Time, values_from = Temperature, values_fn = mean)

# QUESTION 3.7  Monday Noon is now 76. Is averaging the right call? Name
# one other choice and say when it would be better.
#

# The rule: going to ggplot or group_by()? LONG. Comparing two columns
# row by row, or showing a table to a person? WIDE.
# Pivoting loses nothing: you can always go back, as long as every row
# can be identified.


# =====================================================================
# PART 4 · WHOSE ROWS SURVIVE?  (§10.4.1–10.4.4)
# =====================================================================
# Why does data live in separate tables? The starwars data ships with
# dplyr: one row per character.
# TODO 4.1  How many characters in starwars have species "Human"?
# (Hint: sum() a TRUE/FALSE test. species has NAs, so add na.rm = TRUE.)




# Already typed for you: the book shows these two tables only as
# pictures. Index 3 is only in t1; Index 4 is only in t2.
t1 <- tibble(Index = c(1, 2, 3), Name = c("Joe", "Jane", "Jack"))
t2 <- tibble(Index = c(1, 2, 4), Age  = c(20, 18, 22))
t1
t2

# PREDICT 4.2  How many rows will each join return?
#   left_join(t1, t2)   ______     right_join(t1, t2)  ______
#   inner_join(t1, t2)  ______     full_join(t1, t2)   ______

# TODO 4.3  Run all four joins, each with  by = "Index", and check your
# predictions.






# QUESTION 4.4  For each join, whose rows survive? One line each.
#

# Already typed for you: the same join with the tables swapped.
left_join(t2, t1, by = "Index")

# QUESTION 4.5  Which join in TODO 4.3 kept the same rows? Why do most
# people just use left_join() and choose the left table on purpose?
#

# QUESTION 4.6  After left_join(t1, t2), Jack's Age is NA. Is it missing
# the way Monday meant? Should you fill it with the mean age (20)?
#

# The rule: every join answers one question: whose rows survive?
# And every NA a join creates needs Monday's question: why is it
# missing?


# =====================================================================
# QUICK REFERENCE
# =====================================================================
# pivot_longer(cols, names_to, values_to)   wide -> long   (for ggplot,
#                                           group_by)
# pivot_wider(names_from, values_from)      long -> wide   (compare two
#                                           columns in a row, tables
#                                           for people)
# values_fn = mean                          what to do when one cell gets
#                                           two values (a decision!)
# left_join(x, y, by = "key")               every row of x survives
# right_join(x, y, by = "key")              every row of y survives
# inner_join(x, y, by = "key")              only rows both tables know
# full_join(x, y, by = "key")               every row from either table
# =====================================================================
