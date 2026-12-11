# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 3 (Section 3.6) · Data Frames
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
#  HOW TO USE THIS FILE
#    - Type your code on the blank lines under each TODO, as we go.
#    - Data that is long to type is already here. Just run those lines.
#    - PREDICT lines: write your guess in the comment BEFORE you run anything.
#
#  Lab 3 starts partway through class. Same file, keep going.
# ==============================================================================

# Your name:
# Date:



# ------------------------------------------------------------------------------
# PART 0 — WHERE WE LEFT OFF WEDNESDAY
# ------------------------------------------------------------------------------

# Already typed for you. Run it — this is the frame we use all hour.
df <- data.frame(
  name    = c("Alice", "Bob", "Charlie", "David", "Eve"),
  age     = c(25, 30, 35, 40, 45),
  height  = c(5.6, 5.8, 5.9, 6.0, 6.2),
  married = c(TRUE, FALSE, TRUE, TRUE, FALSE)
)

# A data frame is a list of equal-length vectors. Everything below follows
# from that one sentence.



# ------------------------------------------------------------------------------
# PART 1 — THE INSPECTION RITUAL                                       (3.6.4)
# ------------------------------------------------------------------------------
# Do this to EVERY dataset you ever open, in this order, before anything else.

# TODO 1.1  str(df)      — what are the columns, and what type is each one?



# TODO 1.2  head(df)     — then head(df, n = 3)




# TODO 1.3  summary(df)  — read the age column. What is the median?



# TODO 1.4  nrow(df), ncol(df), names(df)   — three short lines.





# Look at what str() called the  name  column:  chr , not a factor.
# Older tutorials online will tell you otherwise. That changed in R 4.0.



# ------------------------------------------------------------------------------
# PART 2 — FOUR BRACKETS, TWO DIFFERENT ANSWERS                        (3.6.2)
# ------------------------------------------------------------------------------

# PREDICT FIRST. Write "data.frame" or "vector" in each blank. Do not run yet.
#
#   class(df[1])      ->  ____________________
#   class(df[[1]])    ->  ____________________
#   class(df[, 1])    ->  ____________________
#   class(df[1, ])    ->  ____________________

# TODO 2.1  Now run all four.





# THE RULE: a comma means "rows and columns". Ask for one column WITH a comma
# and the data frame collapses to a plain vector. Ask without the comma and it
# stays a data frame.
#
# This is the single most common way student code breaks: a function that
# expects a data frame silently receives a vector, and the error appears three
# lines later somewhere else.

# TODO 2.2  Get the  name  column with  $  . What class comes back?



# ------------------------------------------------------------------------------
# PART 3 — SUBSETTING                                                  (3.6.3)
# ------------------------------------------------------------------------------

# TODO 3.1  First three rows, first two columns.



# TODO 3.2  First three rows, but name the columns instead of numbering them:
#           df[1:3, c("name", "age")]



# TODO 3.3  Rows 1, 3 and 5 — all columns. Leave the column slot empty.



# TODO 3.4  All rows, but only the name and height columns.



# ------------------------------------------------------------------------------
# PART 4 — FILTERING ROWS WITH A LOGICAL VECTOR
# ------------------------------------------------------------------------------

# TODO 4.1  Everyone older than 32, showing only name and age.
#           Use  df[df$age > 32, c("name", "age")]



# TODO 4.2  Look at the row numbers on the left of your result.
#           They are not 1, 2, 3. Write in a comment why.
#
#

# TODO 4.3  Your turn, no template: everyone who is married.



# In Chapter 7 you will write this as  filter(df, age > 32)  and it will feel
# like a different language. It is not. It is this, with nicer syntax.



# ==============================================================================
#  LAB 3 STARTS HERE — Chapter 3, in class, graded on completion
# ------------------------------------------------------------------------------
#  Finish it or mostly finish it and you have the credit. Correctness is not
#  scored. Getting stuck is fine; sitting still is not.
#
#  You MAY use the R Script Grader to find an error in your own code.
#  No other AI assistant during lab.
#
#  Save your completed script when finished. Anything you do not
#  finish in the room is due by end of day.
# ==============================================================================

# Already typed for you. A different dataset, so this is not a copy of the
# hour above. Run it.
courses <- data.frame(
  code     = c("DTA 250", "DTA 275", "DTA 375", "CMS 120", "MAT 111"),
  seats    = c(24, 18, 20, 30, 35),
  credits  = c(4, 4, 4, 2, 4),
  required = c(TRUE, TRUE, FALSE, FALSE, TRUE)
)

# LAB 1.  Run the inspection ritual on  courses . All six functions.







# LAB 2.  Pull the  seats  column out twice: once so you get a VECTOR, and
#         once so you get a DATA FRAME. Use class() to prove each one.




# LAB 3.  Subset three ways:
#         (a) the first two rows, all columns
#         (b) all rows, just code and credits
#         (c) only the courses worth 4 credits




# LAB 4.  PREDICT, then run:
#           c(24, 18, "twenty", 30)
#         What class comes back?  ____________________
#         Why does that matter for the  seats  column of a real dataset?



# FINISHED EARLY?
#   Add a column called  full  to  courses  that is TRUE when seats is 25
#   or more. One line, using $ and a comparison.



# ==============================================================================
#  CHAPTER 3 QUICK REFERENCE — keep this for the homework
# ------------------------------------------------------------------------------
#  BUILD        c(...)  1:5  matrix(x, nrow=, ncol=, byrow=)  array(x, dim=)
#               list(name = value, ...)   data.frame(col = values, ...)
#
#  INSPECT      class()  str()  head()  tail()  summary()
#               length()  nrow()  ncol()  names()  levels()
#
#  VECTOR       v[3]        one element by position
#               v[v > 5]    logical indexing — keep what is TRUE
#               v[-1]       drop the first element
#
#  MATRIX       m[2, 3]     row, column        t(m)   transpose
#               m * m       elementwise        m %*% m   matrix multiply
#
#  ARRAY        a[i, j, k]  row, column, layer
#
#  LIST         L$name      L[["name"]]      L[[2]]
#
#  DATA FRAME   df$col           a vector
#               df["col"]        a data frame
#               df[, "col"]      a VECTOR — the comma collapses it
#               df[1, ]          a data frame (one row)
#               df[df$x > 5, ]   filter rows
#
#  TRAPS        one vector holds one type: logical -> numeric -> character
#               unequal lengths recycle, with only a warning
#               as.numeric(factor) gives level codes, not your numbers
#                 -> use as.numeric(as.character(f))
# ==============================================================================
