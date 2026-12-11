# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 13 (Sections 13.2.1, 13.3.1) · Quiet: theme() Turns Down Everything Else
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter.
#  - Long setup code is already typed for you. Choosing what to change,
#    and why, is the lesson.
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

# diamonds ships with ggplot2: 53,940 diamonds, with carat (weight),
# price in US dollars, and clarity from I1 (worst) to IF (flawless).
levels(diamonds$clarity)

# The RPG data from Chapter 5, for Parts 5 and 6. No internet? Use the
# second line with the local CSV from Book Code/.
RPG <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")
# RPG <- read.csv("RPG.csv")

# Which ggplot2 do you have? It matters in Part 3.
packageVersion("ggplot2")


# =====================================================================
# PART 1 · WHICH CLARITY COSTS THE MOST?
# =====================================================================
# PREDICT 1.1  Which clarity has the HIGHEST median price?   ______

# TODO 1.2  Median price AND median carat for each clarity:
#   diamonds |> group_by(clarity) |>
#     summarise(n = n(), median_price = median(price),
#               median_carat = median(carat))




# QUESTION 1.3  The last column explains it. How?
#


# =====================================================================
# PART 2 · THE COLORS ARE DOING THE ANALYSIS
# =====================================================================
# Already typed for you: the plot from last semester.
p1 <- ggplot(
  data = diamonds,
  mapping = aes(x = carat, y = price, color = clarity)
) +
  geom_point() +
  labs(
    title = "Carat vs. Price",
    subtitle = "Color by Clarity",
    x = "Carat",
    y = "Price"
  )
p1

# TODO 2.1  Compare at the SAME weight. Keep diamonds between 0.95 and
# 1.05 carat, then the median price for each clarity.




# TODO 2.2  Rebuild p1:
#  - in geom_point(), add alpha = 0.3 and size = 0.6 so the 53,940
#    points stop hiding each other
#  - a subtitle that states the finding instead of "Color by Clarity"
#  - y = "Price (USD)", and color = "Clarity" for the legend title




# QUESTION 2.3  Look at the legend. What happened to it, and why?
#

# The rule: "Color by Clarity" describes the code. The subtitle should
# describe the finding.


# =====================================================================
# PART 3 · TEXT, THEN LINES, THEN BACKGROUNDS  (§13.2.1.1-13.2.1.3)
# =====================================================================
# theme() changes how the plot LOOKS, never what it shows. Four helpers:
#   element_text()  any text        element_line()   any line
#   element_rect()  any box/fill    element_blank()  remove it

# PREDICT 3.1  Last semester's script had a typo: legend_title instead
# of legend.title. What will R do?   ______
#
# TODO 3.2  Type it and run it: p1 + theme(legend_title = element_text(size = 12))
# Read EVERYTHING in the console.




# The rule: a warning can mean R ignored a line of your code. Read it
# before you trust the plot.

# Already typed for you: the text elements, typo fixed.
p_text <- p1 +
  theme(
    plot.title = element_text(face = "bold", size = 16, hjust = 0.5, color = "black"),
    plot.subtitle = element_text(size = 14, hjust = 0.5, color = "dimgray"),
    axis.title = element_text(size = 12, color = "gray20"),
    axis.text = element_text(size = 10, color = "gray40"),
    legend.title = element_text(size = 12, color = "gray20"),
    legend.text = element_text(size = 10, color = "gray40")
  )
p_text

# TODO 3.3  Lines and backgrounds. Add to p_text:
#   panel.grid.major  = element_line(color = "gray70")
#   panel.background  = element_rect(fill = "gray85")
#   legend.background = element_rect(fill = "gray90")
#   plot.background   = element_rect(fill = "gray90")




# TODO 3.4  The fourth helper. Remove the minor gridlines completely:
# panel.grid.minor = element_blank()




# =====================================================================
# PART 4 · ORDER MATTERS
# =====================================================================
# Already typed for you: the same two pieces, in two orders.
pa <- p1 +
  theme(plot.title = element_text(face = "bold", hjust = 0.5)) +
  theme_minimal()
pb <- p1 +
  theme_minimal() +
  theme(plot.title = element_text(face = "bold", hjust = 0.5))

# PREDICT 4.1  Which one has a bold, centered title?   ______
# TODO 4.2  Print pa, then pb.




# The rule: start from a complete theme, then adjust it with theme().
# The other order erases your work.


# =====================================================================
# PART 5 · AI SECTION: READ THE PROMPT AGAINST THE CODE  (§13.2.1.5)
# =====================================================================
# The book's prompt, in part: "light gray for the background, white for
# the plot background, and light gray for the major and minor
# gridlines". Already typed for you: the AI's code, as printed.
p_ai <- ggplot(RPG, aes(x = Level, y = Magic)) +
  geom_point() +
  scale_x_continuous(limits = c(0, 100), breaks = seq(0, 100, by = 20)) +
  scale_y_continuous(limits = c(0, 100), breaks = seq(0, 100, by = 20)) +
  labs(title = "Scatter Plot of Level vs Magic", x = "Level", y = "Magic") +
  theme(
    plot.background = element_rect(fill = "lightgray", color = NA),
    panel.background = element_rect(fill = "white", color = NA),
    panel.grid.major = element_line(color = "lightgray"),
    panel.grid.minor = element_line(color = "lightgray"),
    plot.title = element_text(size = 16, face = "bold", hjust = 0.5),
    axis.title = element_text(size = 14, color = "black")
  )
p_ai

# QUESTION 5.1  The book's own §13.2.1.3 made the PANEL gray and the
# PLOT white. The AI did the reverse. Who got it wrong?
#

# QUESTION 5.2  The book says the AI "didn't color the points by the
# Class variable". Did the prompt ask it to?
#

# TODO 5.3  Rewrite the background sentence of the prompt using
# ggplot2's own element names, panel.background and plot.background.
# Write it as a comment.
#

# The rule: when an AI's output is off, check your prompt first. Name
# the elements you mean.


# =====================================================================
# PART 6 · WHO CHOSE WHERE THE TWO AXES MEET?  (§13.3.1)
# =====================================================================
# Already typed for you: the book's dual-axis plot, as printed.
fboss_count <- RPG |>
  filter(FBoss == TRUE, Class %in% c("Magician", "Sorcerer", "BattleMage")) |>
  group_by(Level) |>
  summarise(n = n())

ggplot() +
  geom_point(data = RPG |>
               filter(Class %in% c("Magician", "Sorcerer", "BattleMage")),
             mapping = aes(x = Level, y = Magic)) +
  geom_col(data = fboss_count,
           mapping = aes(x = Level, y = n * 10),
           fill = "red", alpha = 0.3) +
  scale_y_continuous(sec.axis = sec_axis(~./10, name = "Num/Defeated Final Boss")) +
  labs(title = "Magic vs. Level vs. FBoss",
       subtitle = "Class types are Magician, Sorcerer, and BattleMage",
       x = "Level", y = "Magic")

# TODO 6.1  How does the data spell the third class? Use
# table(RPG$Class). Then count the magic-class rows the book's filter
# keeps, and the rows it SHOULD keep.




# TODO 6.2  Fix the spelling in fboss_count. What is the tallest bar
# now? Use max(fboss_count$n). Times 10, where does it reach on a
# Magic axis that ends at 100?




# QUESTION 6.3  The 10 is a choice. What happens to the story if it is
# 2? If it is 20?
#

# The rule: two axes on one panel means you chose where they line up.
# Say so, or use two panels.


# =====================================================================
# BEFORE FRIDAY
# =====================================================================
# Friday's maps need one package. Run this ONCE, tonight:
# install.packages("maps")


# =====================================================================
# QUICK REFERENCE
# =====================================================================
# theme(plot.title = element_text(face = "bold", size = 16, hjust = 0.5))
# theme(axis.title = element_text(...), axis.text = element_text(...))
# theme(legend.title = ..., legend.text = ...)   a DOT, not an underscore
# theme(panel.grid.major = element_line(color = "gray70"))
# theme(panel.grid.minor = element_blank())      remove an element
# theme(panel.background = element_rect(fill = "gray85"))   inside the axes
# theme(plot.background  = element_rect(fill = "gray90"))   the whole plot
# theme_minimal() + theme(...)                   complete theme FIRST
# geom_point(alpha = 0.3, size = 0.6)            overplotting is a data
#                                                decision, not a theme one
# scale_y_continuous(sec.axis = sec_axis(~ . / 10, name = "..."))
# =====================================================================
