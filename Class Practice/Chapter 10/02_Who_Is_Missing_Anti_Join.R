# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 10 (Sections 10.4.5-10.4.8) · Who Is Missing: semi_join and anti_join
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter. Do NOT click Source: one line is supposed to stop
#    with an error, and reading that error is the lesson.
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
# dplyr does the joins. palmerpenguins (from Monday) is needed once, in
# Part 5. If you see  there is no package called 'palmerpenguins'
# run  install.packages("palmerpenguins")  now.
library(dplyr)


# =====================================================================
# PART 1 · TWO JOINS THAT ONLY FILTER  (§10.4.5–10.4.6)
# =====================================================================
# Already typed for you: Wednesday's two tables again.
t1 <- tibble(Index = c(1, 2, 3), Name = c("Joe", "Jane", "Jack"))
t2 <- tibble(Index = c(1, 2, 4), Age  = c(20, 18, 22))

# PREDICT 1.1  semi_join() keeps the rows of t1 that HAVE a match in t2.
# anti_join() keeps the rows of t1 that DON'T. Which names come back?
#   semi_join(t1, t2)  ______________     anti_join(t1, t2)  ______________

# TODO 1.2  Run both, each with  by = "Index".




# QUESTION 1.3  Neither result has an Age column. Why not?
#

# ---- Direction matters -----------------------------------------------
# band_members and band_instruments ship with dplyr. Look at them first.
band_members
band_instruments

# PREDICT 1.4  Who is in a band but has no instrument on file?  ______
#              Who plays an instrument but is in no band on file?  ______

# TODO 1.5  Answer each question with ONE anti_join(..., by = "name").
# Think about which table goes first for each question.




# The rule: an anti join asks "who in MY list has no partner over
# there?" Flip the order and you ask the opposite question.


# =====================================================================
# PART 2 · THE ROSTER AUDIT
# =====================================================================
# Already typed for you: five students, and the Homework 9 submissions.
roster <- tibble(
  student = c("Ana", "Ben", "Cleo", "Dev", "Eli"),
  points  = c(88, 74, 91, 65, 80)      # course points so far
)
subs <- tibble(
  student = c("Ana", "Ana", "Ben", "cleo", "Dev"),
  points  = c(46, 49, 40, 47, 44)      # Homework 9 scores
)
roster
subs

# QUESTION 2.1  Before running anything: look closely at subs. What in
# it could cause trouble in a join?
#

# PREDICT 2.2  Who has not submitted Homework 9?   ______

# TODO 2.3  Find out with an anti join of roster against subs
# (by = "student").




# TODO 2.4  Now flip it: which submissions match NOBODY on the roster?




# QUESTION 2.5  Why run the anti join in BOTH directions before you
# trust a join?
#

# ---- The join itself -------------------------------------------------
# PREDICT 2.6  roster has 5 students. How many rows will
# roster |> left_join(subs, by = "student")  return?   ______

# TODO 2.7  Run the left join, save it as joined, print it, and check
# nrow().





# QUESTION 2.8  That one join has THREE silent problems. Name them.
#

# Already typed for you: the Homework 9 average from the joined table.
mean(joined$points.y, na.rm = TRUE)
# QUESTION 2.9  Whose score is counted twice in that average, and whose
# real score is left out?
#

# ---- State your assumption and let R check it ------------------------
# Already typed for you. This line is SUPPOSED to stop with an error.
# Run it and read the error message.
roster |> left_join(subs, by = "student", relationship = "one-to-one")

# QUESTION 2.10  What does the error say, and which student is it
# pointing at?
#


# =====================================================================
# PART 3 · THE JOIN WITH NO by
# =====================================================================
# PREDICT 3.1  roster and subs BOTH have a student column and a points
# column. What will left_join() match on if you don't say?   ______

# Already typed for you. No error, just a message. Read it.
roster |> left_join(subs)

# QUESTION 3.2  Why did nothing match? And why is "no error" a problem?
#

# TODO 3.3  Fix it by writing  by = "student". What do points.x and
# points.y mean?




# The rule: the same name doesn't mean the same meaning. Always write by.


# =====================================================================
# PART 4 · WHEN WOULD YOU REACH FOR anti_join()?
# =====================================================================
# QUESTION 4.1  With your partner, invent one use from your own life.
# Which table goes first?
#

# ---- Missing rows you cannot see (§10.4.7.1) --------------------------
# Already typed for you: a small stand-in for the book's starwarsdb
# tables. people's species column should match species' name column.
people <- tibble(
  name      = c("Luke Skywalker", "C-3PO", "Chewbacca", "Yoda"),
  species   = c("Human", "Droid", "Wookiee", "Yoda's species"),
  homeworld = c("Tatooine", "Tatooine", "Kashyyyk", NA)       # the character's planet
)
species <- tibble(
  name           = c("Human", "Droid", "Wookiee", "Yoda's species"),
  classification = c("mammal", "artificial", "mammal", "mammal"),
  homeworld      = c("Coruscant", NA, "Kashyyyk", NA)         # the species' planet
)

# TODO 4.2  Check before you join: which people have a species that the
# species table doesn't know? Use
# people |> anti_join(species, join_by(species == name))




# Already typed for you: the book adds a character called JJ.
people <- people |> add_row(name = "JJ", species = "Alien", homeworld = NA)

# PREDICT 4.3  Run the same check again. What comes back?   ______

# TODO 4.4  Run the check again.




# QUESTION 4.5  Could is.na() have found this problem? Why not?
#

# The rule: is.na() finds the gaps you can see. anti_join() finds the
# rows that should exist and don't.


# =====================================================================
# PART 5 · AI SECTION: IT DID WHAT WAS ASKED, NOT WHAT WAS MEANT
# =====================================================================
# ---- Gemini's left join (§10.4.8) ------------------------------------
# TODO 5.1  Left join people to species with  join_by(species == name).
# Look carefully at the column names in the result.




# QUESTION 5.2  There are two homeworld columns. Which is which? The AI's
# answer in the book never mentions them. Would you have noticed?
#

# ---- Copilot's fill (§10.2.5) -----------------------------------------
# Already typed for you: the code Copilot gave the book when asked to
# fill "the numerical columns" of penguins with the column mean.
library(palmerpenguins)
p_ai <- penguins
numeric_cols <- sapply(p_ai, is.numeric)
p_ai[ , numeric_cols] <- lapply(p_ai[ , numeric_cols], function(x) {
  x[is.na(x)] <- mean(x, na.rm = TRUE)
  return(x)
})

# TODO 5.3  Which columns did it touch? Print numeric_cols. Then compare
# class(penguins$year) with class(p_ai$year).





# QUESTION 5.4  year had no NAs, so its values did not change. Why is it
# still a problem that the code touched year?
#

# The rule: after any AI-written wrangling, check which columns it
# touched, and whether each one should have been touched.


# =====================================================================
# BEFORE NEXT WEEK · PHASE 1, AI BRAINSTORMING
# =====================================================================
# Bring three facts about your group's dataset:
#  1. Missing values: how many in each key column, and why?
#     colSums(is.na(your_data))
#  2. Shape: is it long or wide for the questions you want to ask?
#  3. Joins: does it need one? Which table is the left one?
# And label each research question: describing your data, or claiming
# something beyond it?


# =====================================================================
# QUICK REFERENCE
# =====================================================================
# semi_join(x, y, by = "key")     rows of x WITH a partner in y; no new
#                                 columns
# anti_join(x, y, by = "key")     rows of x WITHOUT a partner in y; no
#                                 new columns
# join_by(a == b)                 when the key has different names in
#                                 the two tables
# relationship = "one-to-one"     make R stop if a key is duplicated
# points.x / points.y             same column name in both tables:
#                                 .x is the left table, .y the right
# =====================================================================
