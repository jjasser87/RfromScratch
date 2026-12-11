# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 11 (Sections 11.2, 11.3.1-11.3.5) · Same Name, Different String
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter.
#  - Every vector and table we experiment with is already typed for
#    you. Typing data is not the lesson; deciding what to do with it is.
#  - PREDICT: write your guess on the blank BEFORE you run the code.
#  - TODO: write the code in the space under the comment.
#  - QUESTION: answer as a comment, in your own words.
#
#
# Name: ______________________   Date: ______________
# =====================================================================

# ---- Setup -----------------------------------------------------------
# stringr and dplyr both come with the tidyverse you installed in
# Week 4. Nothing new to install today.
library(stringr)
library(dplyr)


# =====================================================================
# PART 1 · WHY CLEO WENT MISSING ON FRIDAY
# =====================================================================
# Friday's anti join said Cleo never submitted Homework 9. She had
# typed her name as "cleo".

# PREDICT 1.1  TRUE or FALSE? (and a number for the third one)
#   "Cleo" == "cleo"     ______        "Cleo " == "Cleo"     ______
#   nchar("Cleo ")       ______

# Already typed for you. Run all three.
"Cleo" == "cleo"
"Cleo " == "Cleo"
nchar("Cleo ")

# TODO 1.2  Use tolower() on BOTH sides so the first comparison is TRUE.




# The rule: two strings match only if EVERY character matches.
# Clean before you compare.


# =====================================================================
# PART 2 · COUNTING AND CUTTING  (§11.2.1–11.2.2, §11.3.1–11.3.2)
# =====================================================================
text <- "Hello, World!"

# TODO 2.1  Count the characters in text with nchar(), then pull out
# "World" with substr(text, 8, 12).




# PREDICT 2.2  What is character number 7 of text?   ______
substr(text, 7, 7)

# ---- On a whole column at once --------------------------------------
# Already typed for you: four course codes.
codes <- c("DTA 250", "DTA 375", "MAT 111", "CMS 1700")

# PREDICT 2.3  substr(codes, 5, 7) cuts characters 5 to 7 from EVERY
# code. Write what you expect for each:
#   ______   ______   ______   ______
substr(codes, 5, 7)

# QUESTION 2.4  What happened to CMS 1700, and did R warn you?
#

# TODO 2.5  Check the assumption with nchar(codes). Then cut from
# position 5 to the END with str_sub(codes, 5).




# ---- Is a course number a number? -----------------------------------
# PREDICT 2.6  as.numeric("02134") gives   ______   (02134 is a Boston
# ZIP code.)
as.numeric("02134")

# QUESTION 2.7  Name a column in your group's dataset that looks like a
# number but is really a label.
#

# The rule: cutting by position assumes every value has the same
# width, so check with nchar(). If you'd never add it up, keep it text.


# =====================================================================
# PART 3 · GLUING, AND WHAT NA DOES TO GLUE  (§11.2.3, §11.3.3)
# =====================================================================
# PREDICT 3.1  Space or no space?
#   paste("Hello", "World")   ______      str_c("Hello", "World")   ______

# TODO 3.2  Run both. Then make str_c() put a space in with sep = " ",
# and try paste0().




# ---- A missing middle name -------------------------------------------
# Already typed for you.
mid <- NA

# PREDICT 3.3
#   paste("Cleo", mid, "Ruiz")               ______
#   str_c("Cleo", mid, "Ruiz", sep = " ")    ______

# TODO 3.4  Run both.




# QUESTION 3.5  Week 9 said anything computed from an unknown is
# unknown. Which function follows that rule? What does the other one
# put into your data, and will is.na() catch it?
#

# The rule: paste() hides missing values inside the text; str_c()
# keeps them missing.


# =====================================================================
# PART 4 · TO CLEAN OR NOT TO CLEAN  (§11.2.4–11.2.5, §11.3.4–11.3.5)
# =====================================================================
# Already typed for you: what 13 students typed when a survey asked
# for their major.
majors <- c("Data Analytics", "data analytics", "DATA ANALYTICS",
            "Data Analytics ", " Data  Analytics", "Data Analytics (DTA)",
            "Data Analytic", "DA", "Business Analytics",
            "business analytics", "Computer Science", "Comp Sci", "CS")

# TODO 4.1  How many DIFFERENT strings are there? Use
# length(unique(majors)).




# ---- trim vs squish ---------------------------------------------------
# Already typed for you. Look closely at the middle of each result.
str_trim("  Data  Analytics  ")
str_squish("  Data  Analytics  ")

# QUESTION 4.2  What does str_squish() fix that str_trim() doesn't?
#

# PREDICT 4.3  After lowercasing and squishing, how many different
# strings will be left?   ______

# TODO 4.4  Make clean <- str_squish(str_to_lower(majors)), then count
# the unique values and look at sort(table(clean), decreasing = TRUE).




# QUESTION 4.5  With your partner: which of the 8 that are left are
# really the same major? How do you KNOW? Could the code know?
#

# ---- Merging by meaning: a lookup table someone wrote down ------------
# Already typed for you: one person's decisions, written down.
lookup <- tibble(
  clean = c("data analytics", "data analytics (dta)", "data analytic",
            "da", "business analytics", "computer science", "comp sci",
            "cs"),
  major = c("Data Analytics", "Data Analytics", "Data Analytics",
            "Data Analytics", "Business Analytics", "Computer Science",
            "Computer Science", "Computer Science")
)
survey <- tibble(raw = majors, clean = clean)

# TODO 4.6  left_join() survey to lookup by "clean", save it as fixed,
# then run table(fixed$major) and sum(is.na(fixed$major)).




# ---- When cleaning destroys information --------------------------------
# Already typed for you. Run each line and read the output carefully.
str_to_lower(c("US", "us"))
str_to_title(c("mcdonald", "o'brien", "van der berg", "LeBron", "DTA 250"))

# QUESTION 4.7  What went wrong in each line? And what would cleaning do
# to a review that says "GREAT!!!"?
#

# The rule: lowercasing and trimming are safe for COMPARING. Merging by
# meaning needs a lookup table someone wrote and can defend. Clean a
# separate key column; keep the original for display.


# =====================================================================
# PART 5 · FIX FRIDAY'S ROSTER AUDIT
# =====================================================================
# Already typed for you: Friday's two tables, unchanged.
roster <- tibble(
  student = c("Ana", "Ben", "Cleo", "Dev", "Eli"),
  points  = c(88, 74, 91, 65, 80)      # course points so far
)
subs <- tibble(
  student = c("Ana", "Ana", "Ben", "cleo", "Dev"),
  points  = c(46, 49, 40, 47, 44)      # Homework 9 scores
)

# TODO 5.1  Add a key column to BOTH tables:
#   key = str_to_lower(str_trim(student))
# Save them as roster2 and subs2.




# PREDICT 5.2  Who has not submitted now?   ______

# TODO 5.3  Audit in BOTH directions with anti_join(..., by = "key").




# PREDICT 5.4  How many rows does
# roster2 |> left_join(subs2, by = "key")  return now?   ______
nrow(roster2 |> left_join(subs2, by = "key"))

# QUESTION 5.5  Cleo is fixed. Why is it still 6 rows?
#

# ---- If time allows: a messier submissions list -----------------------
# Already typed for you.
subs3 <- tibble(student = c("Ana", "Ben ", "cleo", "DEV", "Eli"))

# TODO 5.6  Try two keys on subs3, auditing with
# roster |> anti_join(...) each time:
#   (a) str_to_lower(student) only      (b) str_to_lower(str_trim(student))
# (Build the same kind of key on roster each time.)




# The rule: each fix solves one problem. After every fix, run the audit
# again.


# =====================================================================
# THIS WEEK · PHASE 1, AI BRAINSTORMING
# =====================================================================
# Before Friday, with your group:
#  1. Open your dataset and list its TEXT columns:
#       names(your_data)[sapply(your_data, is.character)]
#  2. For each text column: what would you need to clean before you
#     could count or compare it?
#  3. Tag each draft research question with its Chapter 9 kind:
#     describing your data, or claiming something beyond it?


# =====================================================================
# QUICK REFERENCE
# =====================================================================
# nchar(x)            str_length(x)          number of characters
# substr(x, 8, 12)    str_sub(x, 8, 12)      characters 8 TO 12 (positions)
#                     str_sub(x, 5)          from 5 to the end
# paste("a", "b")     str_c("a","b",sep=" ") "a b"   (str_c keeps NA as NA)
# paste0("a", "b")    str_c("a", "b")        "ab"
# toupper / tolower   str_to_upper / str_to_lower / str_to_title
# trimws(x)           str_trim(x)            spaces at the two ends
#                     str_squish(x)          ends AND repeated inner spaces
# A key column:  mutate(key = str_to_lower(str_trim(name)))
# =====================================================================
