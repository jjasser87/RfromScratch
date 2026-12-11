# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 5 (Section 5.4) · ggplot2: The Grammar of Graphics
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
#  HOW TO USE THIS FILE
#    - Type your code on the blank lines under each TODO, as we go.
#    - PREDICT lines: write your guess in the comment BEFORE you run anything.
#    - ggplot2 code runs over several lines. Watch where the + goes.
#
#  BEFORE WE START — do this now, it takes ten seconds
#    Run the library() line in Part 1. If you get
#      Error in library(ggplot2) : there is no package called 'ggplot2'
#    then run this ONCE, wait for it to finish, and try again:
#      install.packages("tidyverse")
#    Raise your hand if it is still failing after that. Do not sit quietly.
# ==============================================================================

# Your name:
# Date:



# ------------------------------------------------------------------------------
# PART 1 — LOAD THE PACKAGE AND THE DATA                                 (5.4.1)
# ------------------------------------------------------------------------------

# Already typed for you. Run both lines.
library(ggplot2)
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")

# You may see a line like
#   Warning: package 'ggplot2' was built under R version 4.3.3
# That is a warning, not an error. Nothing is broken. Keep going.

# NOTE: ggplot2 comes inside the tidyverse. library(tidyverse) loads it along
#       with seven other packages and prints a wall of text. library(ggplot2)
#       loads only what we need today. Either is fine.



# ------------------------------------------------------------------------------
# PART 2 — A PLOT IS BUILT IN LAYERS                                     (5.4.1)
# ------------------------------------------------------------------------------

# Base R gave you a whole plot from one function. ggplot2 does the opposite:
# you describe a plot in pieces and add them together. Watch it appear.

# TODO 2.1  Run ggplot() with nothing inside it at all.



# What appeared in the Plots pane? ______________________________________

# TODO 2.2  Now tell it which data, and which column goes on which axis:
#             ggplot(data = df, aes(x = Level, y = Magic))
#           Run it.



# TODO 2.3  What changed from 2.1? What is still missing?
#           ______________________________________________________________



# We now have a canvas with the right axes, the right ranges, and no data drawn
# on it. R knows WHERE things would go. It has not been told WHAT to draw.
# That is the third piece, and it is called a geom.



# ------------------------------------------------------------------------------
# PART 3 — THE POINTS LAYER, AND THE + SIGN                              (5.4.2)
# ------------------------------------------------------------------------------

# TODO 3.1  Add a points layer to the plot from 2.2, using + geom_point().
#           Put geom_point() on its own second line.



# That is a scatter plot. It took three ideas: the data, the mapping, the geom.

# PREDICT FIRST. Do not run until you have written both guesses.
#
#   (a) ggplot(data = df, aes(x = Level, y = Magic))
#       geom_point()
#       ...two separate lines, NO plus sign.   Result: ___________________
#
#   (b) ggplot(data = df, aes(x = Level, y = Magic))
#       + geom_point()
#       ...plus sign at the START of the second line.  Result: ___________

# TODO 3.2  Run version (a). What showed up in the Plots pane, and what showed
#           up in the Console?
#           ______________________________________________________________



# TODO 3.3  Run version (b). Copy the error:
#           ______________________________________________________________



# THE RULE: the + goes at the END of a line, never at the start. R reads a line
# and, if it is already a complete command, runs it. A trailing + is R's way of
# hearing "I am not done yet."
#
# (a) is the dangerous one. No error, no warning, an empty plot, and a confusing
# blob of text in the console. Nothing tells you what went wrong. If you get a
# plot with no data on it, look for a missing +.



# ------------------------------------------------------------------------------
# PART 4 — LABELS WITH labs()                                            (5.4.2)
# ------------------------------------------------------------------------------

# TODO 4.1  Take your working scatter plot and add a third layer, labs(), with
#           title, x and y set. Title it "Level vs. Magic".
#           One argument per line is easier to read.







# base R used main / xlab / ylab. ggplot2 uses labs(title = , x = , y = ).
# Same idea, different spelling. You will meet both.



# ------------------------------------------------------------------------------
# PART 5 — A TREND LINE                                                  (5.4.3)
# ------------------------------------------------------------------------------

# TODO 5.1  Add + geom_smooth(method = "lm") to your labeled scatter plot.







# TODO 5.2  R printed a message in the console. Copy it here:
#           ______________________________________________________________

# That is a message, not a warning and not an error. ggplot2 telling you which
# formula it used. Nothing is wrong.

# TODO 5.3  Run the same plot but leave method out of geom_smooth().
#           Copy the new message: _______________________________________
#           How is the line shaped differently? __________________________



# "lm" means linear model — force a straight line. With no method, ggplot2
# picks a flexible curve for you. Straight is easier to explain to a reader;
# the curve is better at showing where a relationship changes.

# TODO 5.4  What is the grey band around the line? Ask, do not guess.
#           ______________________________________________________________



# ------------------------------------------------------------------------------
# PART 6 — WHERE YOU PUT aes() DECIDES WHAT IT AFFECTS                   (5.4.4)
# ------------------------------------------------------------------------------

# This is the part of ggplot2 people get wrong for years. Three plots, one
# difference between them. Build all three before you interpret any of them.

# TODO 6.1  color = Class inside geom_point() only:
#             ggplot(df, aes(x = Level, y = Magic)) +
#               geom_point(aes(color = Class)) +
#               geom_smooth(method = "lm")







# TODO 6.2  Now move color = Class into geom_smooth() instead, and leave
#           geom_point() plain.







# TODO 6.3  Now put color = Class up in the ggplot() call, inside the top aes().







# TODO 6.4  Fill in what you got. Be specific about how many lines.
#           6.1  points: ____________  lines: ____________
#           6.2  points: ____________  lines: ____________
#           6.3  points: ____________  lines: ____________

# THE RULE: an aes() inside ggplot() applies to every layer below it. An aes()
# inside a geom applies to that layer only.

# TODO 6.5  Look at 6.2, the six trend lines. Which three classes have the
#           highest Magic? ______________________________________________
#           Do all six lines slope the same direction? ___________________



# TODO 6.6  Which of the three plots would you actually use in a report, and
#           what question would it be answering?
#           ______________________________________________________________

# There is no right answer to 6.6. There is a right habit: pick the plot that
# answers your question, not the one with the most ink on it.



# ------------------------------------------------------------------------------
# PART 7 — HISTOGRAMS, ggplot2 STYLE                                     (5.4.5)
# ------------------------------------------------------------------------------

# Same grammar, one variable, a different geom. Note there is no y in aes():
# the geom counts the rows for you.

# TODO 7.1  Histogram of Level, with labs() giving it a title, "Level" on x
#           and "Count" on y.







# TODO 7.2  ggplot2 printed a message about bins. Copy it:
#           ______________________________________________________________

# TODO 7.3  Do what it says. Run it again with binwidth = 5 inside
#           geom_histogram(). Did the message go away?



# TODO 7.4  Try binwidth = 1 and then binwidth = 25.
#           Which one is telling you the truth about this variable?
#           ______________________________________________________________



# This is Monday's breaks argument wearing different clothes. Every histogram
# you will ever make involves this judgment call, and no default is always right
# — that is exactly why ggplot2 nags you about it.



# ------------------------------------------------------------------------------
# PART 8 — DENSITY PLOTS                                                 (5.4.6)
# ------------------------------------------------------------------------------

# A density plot is the smoothed version of a histogram: same shape, no bars,
# no bin decision.

# TODO 8.1  Density plot of Level, labeled, with "Density" on the y-axis.







# TODO 8.2  The y-axis numbers are small — around 0.02 at the peak. What are
#           they NOT? (Hint: they are not percentages, and not counts.)
#           ______________________________________________________________



# TODO 8.3  Now color it by class: add aes(fill = Class) inside geom_density().







# TODO 8.4  Can you read it? ______________  Why not?

# TODO 8.5  Add alpha = 0.2 inside geom_density(), OUTSIDE the aes().







# alpha is transparency: 1 is solid, 0 is invisible. Note where it goes —
# inside the geom but outside aes(), because 0.2 is a fixed setting, not
# something read from a column. Anything mapped FROM your data goes in aes();
# anything you are just choosing goes outside it.

# TODO 8.6  Even with transparency, six overlapping curves is a hard plot to
#           read. What would make it easier?
#           ______________________________________________________________

# Hold that thought. Friday opens with the answer.



# ==============================================================================
#  ggplot2 QUICK REFERENCE
# ------------------------------------------------------------------------------
#  THE THREE PIECES
#    ggplot(data = df, aes(x = , y = )) +   what data, what goes where
#      geom_something() +                   what to draw
#      labs(title = , x = , y = )           what to call it
#
#  GEOMS SO FAR
#    geom_point()        one dot per row (scatter)
#    geom_smooth(method = "lm")   straight trend line + confidence band
#    geom_smooth()       flexible curve; prints a longer message
#    geom_histogram()    bars; use binwidth =
#    geom_density()      smoothed curve, no bins
#
#  aes() — MAPPED FROM DATA          OUTSIDE aes() — FIXED BY YOU
#    aes(x = Level)                    alpha = 0.2
#    aes(color = Class)                color = "blue"
#    aes(fill = Class)                 size = 3
#
#  WHERE aes() LIVES
#    inside ggplot()  -> applies to EVERY layer
#    inside a geom    -> applies to THAT layer only
#
#  THE + SIGN
#    end of the line, always. Never the start of a line.
#    missing + = an empty plot and no error. It is always the missing +.
#
#  MESSAGES THAT ARE NOT PROBLEMS
#    `geom_smooth()` using formula = 'y ~ x'
#    `stat_bin()` using `bins = 30`. Pick better value with `binwidth`.
#    Warning: package 'ggplot2' was built under R version 4.3.3
# ==============================================================================
