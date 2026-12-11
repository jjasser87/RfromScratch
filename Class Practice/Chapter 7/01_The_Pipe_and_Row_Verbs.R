# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 7 (Sections 7.2-7.5) · The Pipe and Row Verbs
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#   Follow along as we go. Each "# TODO" tells you what to type on the
#   blank line(s) under it; the number (TODO 2.3) is how I will call it
#   out in class. "# PREDICT:" means write your guess on that line
#   BEFORE you run the code. Lines already typed for you just need to
#   be run (Ctrl/Cmd + Enter).
#
#
#   Name: ______________________    Date: ______________
# =====================================================================


# ---------------------------------------------------------------------
# 0. DO THIS NOW - two checks before class starts  (~2 min)
# ---------------------------------------------------------------------
# (a) The |> pipe needs R 4.1 or newer. Run this line:
R.version.string
# If the number is below 4.1, raise your hand now - the pipe will not
# work on your machine (you will get an "unexpected" syntax error
# pointing at the pipe) and you need to update R.

# (b) Load dplyr. It came with the tidyverse you installed in Week 4.
library(dplyr)
# You will see "The following objects are masked from 'package:stats':
# filter, lag". That is NOT an error. It means that from now on, when
# you type filter(), R uses dplyr's filter instead of an older one.
# If instead you see: there is no package called 'dplyr'
#   -> raise your hand now, and run: install.packages("dplyr")

# Load the RPG data - same file as Chapters 5 and 6.
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")
# (Offline fallback: df <- read.csv("RPG.csv") if the file is in your folder)


# ---------------------------------------------------------------------
# 1. THE PIPE  |>   (§7.3)
# ---------------------------------------------------------------------
# Read |> out loud as "and then". It takes whatever is on its left and
# hands it to the function on its right as the FIRST argument.

# TODO 1.1  Show the first 6 rows of df the old way: head(df)


# TODO 1.2  Now do exactly the same thing with the pipe: df |> head()


# TODO 1.3  The pipe is for CHAINS. Here is a nested version, already
#           typed - read it from the inside out:
head(filter(df, Level >= 70))
#           Now write the same thing as a pipe - df, and then filter,
#           and then head - one verb per line, |> at the END of a line:



# The rule: |> goes at the END of a line, never the start of the next.
# Start a line with |> and R says: unexpected '|>'
# And the right-hand side must be a CALL - with parentheses:
#   df |> head     -> Error: The pipe operator requires a function call as RHS
#   df |> head()   -> works


# ---------------------------------------------------------------------
# 2. filter() - keep the ROWS that pass a test   (§7.5.1)
# ---------------------------------------------------------------------

# TODO 2.1  Keep only characters with Level 70 or higher, and then
#           count the rows with nrow().
# PREDICT (how many of the 1000?): ________


# TODO 2.2  Level 70 or higher AND Class is "Magician".
#           Separate the two conditions with a COMMA - inside filter(),
#           a comma means AND. Then nrow().


# TODO 2.3  Level 70 or higher OR Class is "Magician". Use | this time.
# PREDICT (bigger or smaller than 2.2?): ________


# TODO 2.4  Type this deliberately wrong - one = instead of two:
#           df |> filter(Class = "Knight")
#           Read the error. dplyr is being unusually kind here.


# TODO 2.5  Now type Class == "knight" (lower-case k), and then nrow().
# PREDICT: ________


# A filter that matches nothing is NOT an error. You get zero rows and
# no complaint. "knight" is not "Knight".


# ---------------------------------------------------------------------
# 3. PREDICT FIRST - two ways to be quietly wrong
# ---------------------------------------------------------------------
# Knights and Tanks together: 169 + 151 = 320 characters.

# TODO 3.1  Run this and write down the number it gives:
df |> filter(Class == c("Knight", "Tank")) |> nrow()
# PREDICT (before running): ________     ACTUAL: ________

# TODO 3.2  Now the right way. %in% asks "is this value IN the list?"
#           Filter Class %in% c("Knight", "Tank"), and then nrow().


# Why 3.1 was wrong: == compares row 1 to "Knight", row 2 to "Tank",
# row 3 to "Knight"... taking turns. Half the Knights and half the Tanks
# get checked against the wrong word. No error, no warning - because
# 1000 rows divides evenly by 2, R had nothing to complain about.
# RULE: == for ONE value.  %in% for a LIST of values.

# TODO 3.3  Last week's precedence rule, back again. Run both lines:
df |> filter(Level >= 70 & Class == "Magician" | Class == "Sorcerer") |> nrow()
df |> filter(Level >= 70 & (Class == "Magician" | Class == "Sorcerer")) |> nrow()
# PREDICT (same or different?): ________
# Which line means "high-level spellcasters"? ________


# ---------------------------------------------------------------------
# 4. slice() - keep rows by POSITION   (§7.5.2)
# ---------------------------------------------------------------------

# TODO 4.1  Keep rows 1 through 5.


# TODO 4.2  Keep only rows 1, 3 and 5 (use c()).


# TODO 4.3  Ask for row 1001 of a 1000-row data frame.
# PREDICT (error, NA, or something else?): ________



# ---------------------------------------------------------------------
# 5. arrange() - put the rows in ORDER   (§7.5.3)
# ---------------------------------------------------------------------

# TODO 5.1  Sort by Level, lowest first, and then head().


# TODO 5.2  Sort by Level, highest first. Wrap the column in desc().
#           Then head().


# TODO 5.3  Sort by TWO columns: Class (A to Z), and within each class
#           by Level highest first. Then head().


# Why not arrange(-Class)? Minus only works on numbers. For text,
# always use desc(). Try it once and read the error:
#   df |> arrange(-Class)


# ---------------------------------------------------------------------
# 6. CLOSE - what the row verbs cannot do
# ---------------------------------------------------------------------

# TODO 6.1  Keep only the Knights, and SAVE the result as knights
#           (knights <- df |> ...). Then print mean(knights$Level).


# TODO 6.2  Check: how many rows does df have now? nrow(df)
# PREDICT: ________
# Nothing you piped today changed df. The pipe shows you a result;
# only <- keeps it.

# Now: the average Level for all SIX classes. With what we have today
# that is six copies of TODO 6.1. Last Wednesday you wrote boss_rate()
# and called it six times for the same reason.
# Wednesday: the column verbs. Friday: one line does all six classes.

# ---------------------------------------------------------------------
# QUICK REFERENCE - today
#   df |> f()                 "df, and then f"
#   filter(A, B)              rows where A AND B
#   filter(A | B)             rows where A OR B
#   filter(x %in% c(...))     x is any value in the list
#   slice(1:5)                rows by position
#   arrange(x) / arrange(desc(x))    sort up / down
# =====================================================================
