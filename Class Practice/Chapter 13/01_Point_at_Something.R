# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 13 (Section 13.3.2.1 + labs) · Point: Highlight, Label, Annotate
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter.
#  - Long setup code is already typed for you. Building the layers is
#    the lesson.
#  - PREDICT: write your guess on the blank BEFORE you run the code.
#  - TODO: write the code in the space under the comment.
#  - QUESTION: answer as a comment, in your own words.
#
#
# Name: ______________________   Date: ______________
# =====================================================================

# ---- Setup -----------------------------------------------------------
library(dplyr)
library(ggplot2)

# mpg ships with ggplot2: 234 cars, 1999 and 2008 models, from
# fueleconomy.gov. displ is engine size in litres, hwy and cty are
# highway and city miles per gallon.
dim(mpg)

names(mpg)

# =====================================================================
# PART 1 · THE CHART THAT SHOWS EVERYTHING
# =====================================================================
# Already typed for you: every car, colored by class.
ggplot(data = mpg, mapping = aes(x = displ, y = hwy, color = class)) +
  geom_point()

# PREDICT 1.1  Which kind of car breaks the pattern "bigger engine,
# worse mileage"?   ______

# TODO 1.2  The file has 234 rows. How many DIFFERENT points are on the
# chart? Use nrow(distinct(mpg, displ, hwy)).




# QUESTION 1.3  Every value on this chart is correct. What does the
# chart tell a reader?
#


# =====================================================================
# PART 2 · HIGHLIGHT WITH A SECOND LAYER
# =====================================================================
# TODO 2.1  Keep only the two-seaters: filter(class == "2seater").
# Call the result two, then look at it with
# two |> select(manufacturer, model, year, displ, hwy)




# QUESTION 2.2  What are the "sports cars" in this file?
#

# Already typed for you: the base layer, every car in light gray.
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(color = "gray70")

# TODO 2.3  Copy the base layer, then add a SECOND geom_point() that
# draws only two, in red: geom_point(data = two, color = "red").
# Add a THIRD layer that draws an open ring around them:
# shape = 1, size = 3. Save the plot as p and print it.




# PREDICT 2.4  Lab 4 again. What color are these points?   ______
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(aes(color = "red"))

# The rule: a color you choose goes OUTSIDE aes(). Inside aes() means
# "color by this column".


# =====================================================================
# PART 3 · A TITLE THAT SAYS SOMETHING
# =====================================================================
# Already typed for you: last semester's labels.
ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point(color = "gray70") +
  labs(title = "Displacement vs. Highway/Gallon",
       x = "Displacement",
       y = "Highway/Gallon")

# QUESTION 3.1  What does this title tell the reader that the axes
# don't already say?
#

# TODO 3.2  Write better labels and save them as p2. In labs():
#   title    = what the chart SHOWS (a finding, one sentence)
#   subtitle = the numbers behind it
#   x, y     = what was measured, with units
#   caption  = "Source: fueleconomy.gov, 1999 and 2008 models (ggplot2::mpg)"
# Hint: the five Corvettes get 23-26 mpg on the highway; the other cars
# with engines of 5.7 litres or more get 14-18.




# The rule: the axes say what was measured. The title says what you
# found.


# =====================================================================
# PART 4 · ONE LABEL, OR 234?
# =====================================================================
# Already typed for you: a label added with geom_text(), on a plot that
# has its data in ggplot().
p3 <- ggplot(mpg, aes(x = displ, y = hwy)) +
  geom_point() +
  geom_text(aes(x = 6.25, y = 30), label = "Sports cars", color = "red")
p3

# PREDICT 4.1  How many copies of "Sports cars" did that draw?   ______

# TODO 4.2  Count them: nrow(layer_data(p3, 2)) counts the rows that
# layer 2 drew.




# TODO 4.3  Make the same plot with annotate("text", x = 6.25, y = 30,
# label = "Sports cars", color = "red") instead of geom_text(). Save it
# as p4 and count its rows the same way.




# TODO 4.4  Annotate p2. Add a text label and an arrow:
#   annotate("text", x = 6.3, y = 31, color = "red", size = 3.5,
#            label = "Corvettes: big engines,\naverage highway mileage")
#   annotate("segment", x = 6.3, xend = 6.25, y = 29.3, yend = 27,
#            color = "red", arrow = arrow(length = unit(0.15, "cm")))
# \n starts a new line inside a label. Save it as p5.




# The rule: a label you place by hand goes in annotate(). A label for
# every row goes in geom_text().


# =====================================================================
# PART 5 · IS THE LABEL TRUE?
# =====================================================================
# Last semester's label said: "Sports cars consume average amount of
# gas". Check every word of it.

# TODO 5.1  Average highway AND city mpg: first for two, then for every
# car in mpg. summarise(n = n(), hwy = mean(hwy), cty = mean(cty))




# TODO 5.2  The fair comparison: other cars with engines of 5.7 litres
# or more. filter(displ >= 5.7, class != "2seater"), then count(class),
# then summarise the highway mpg:
#   summarise(n = n(), mean_hwy = mean(hwy),
#             min_hwy = min(hwy), max_hwy = max(hwy))
# (Careful: if you name the mean hwy, the min() and max() after it see
# the mean, not the column.)




# QUESTION 5.3  "Sports cars" and "average amount of gas": which words
# does the data support, and which go too far?
#

# The rule: an annotation is a claim. Before it goes on the chart,
# check that the data carries every word of it.


# =====================================================================
# PART 6 · YOUR TURN: THE OTHER END OF THE CHART
# =====================================================================
# TODO 6.1  Highlight the cars that get 40 mpg or more on the highway.
#  1. filter(hwy >= 40) and call it eco. Look at manufacturer, model,
#     year, displ and fl (fuel type: "d" is diesel).
#  2. Gray base layer, eco in dark green.
#  3. Box them: annotate("rect", xmin = 1.7, xmax = 2.1, ymin = 39.5,
#     ymax = 45, fill = NA, color = "darkgreen")
#  4. A title that states what the three cars have in common.




# QUESTION 6.2  Does your title need the word "diesel"? Why?
#


# =====================================================================
# QUICK REFERENCE
# =====================================================================
# geom_point(color = "gray70")              set a color: OUTSIDE aes()
# geom_point(aes(color = class))            color BY a column: inside
# geom_point(data = two, color = "red")     a layer with its own data
# shape = 1, size = 3                       an open ring
# labs(title, subtitle, x, y, caption)      every label in one call
# labs(color = "Vehicle class")             retitle the legend
# "line one\nline two"                      two-line label
# annotate("text", x, y, label)             ONE label, placed by hand
# annotate("segment", x, xend, y, yend,
#          arrow = arrow())                 an arrow
# annotate("rect", xmin, xmax, ymin, ymax,
#          fill = NA)                       a box
# geom_text(aes(label = col))               one label PER ROW
# nrow(layer_data(p, 2))                    rows layer 2 drew
# =====================================================================
