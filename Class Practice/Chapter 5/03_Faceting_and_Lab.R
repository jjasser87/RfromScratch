# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 5 (Sections 5.4.7-5.4.10) · Faceting, Grouped Distributions, and Lab
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
#  HOW TO USE THIS FILE
#    - First half is together, same as always: TODOs and PREDICTs.
#    - Second half is LAB 4. You work, we walk around.
# ==============================================================================

# Your name:
# Date:


# Already typed for you. Run both lines.
library(ggplot2)
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")



# ------------------------------------------------------------------------------
# PART 1 — FACETING: STOP OVERLAPPING, START COMPARING                   (5.4.7)
# ------------------------------------------------------------------------------

# Wednesday ended with six density curves piled on top of each other, and the
# question of how to make that readable. The answer is not a better color
# scheme. It is to stop drawing them on top of each other.

# TODO 1.1  Build the plain density plot of Level again — no fill, no color.



# TODO 1.2  Now add one more layer:  + facet_wrap(~ Class)



# One panel per class. Same axes on every panel, so your eye can compare across
# them honestly. The ~ means "split by".

# TODO 1.3  Look at the Level range from 75 to 100 across the six panels.
#           Which class is most likely to get there? ______________________



# TODO 1.4  Try facet_grid(Class ~ .) on a scatter plot of Level and Magic.







# TODO 1.5  How is facet_grid(Class ~ .) laid out compared to facet_wrap?
#           ______________________________________________________________

# facet_wrap wraps panels into a block, as square as it can. facet_grid puts
# them in a strict row or column: Class ~ . stacks them vertically, . ~ Class
# lines them up horizontally. Stacked is better when you want to compare the
# x-axis; side by side is better for the y-axis.

# TODO 1.6  In the faceted scatter plot, look at Level between 25 and 30.
#           Which class is already at full Magic power that early?
#           ______________________________________________________________



# ------------------------------------------------------------------------------
# PART 2 — BOX PLOTS AND VIOLINS BY GROUP                         (5.4.8, 5.4.9)
# ------------------------------------------------------------------------------

# Monday you got six box plots from boxplot(Magic ~ Class). Same picture, new
# grammar: the grouping variable goes on x, the number goes on y.

# TODO 2.1  Box plot of Magic by Class, labeled.







# TODO 2.2  Among the three magic-using classes — Battlemage, Magician,
#           Sorcerer — which has the LOWEST median Magic?
#           ______________________________________________________________

# That should be a little annoying. Wednesday's colored scatter made Magician
# look like the strongest magic class. Now it is the weakest of the three.
# Both plots are correct. They are answering different questions.

# TODO 2.3  There is one outlier dot on this plot. Which class, roughly what
#           value? ______________________________________________________

# TODO 2.4  Follow the thread. Swap Magic for Weapon and use geom_violin()
#           instead of geom_boxplot().







# TODO 2.5  What does the violin show you about Magician that the box plot of
#           Magic did not? ______________________________________________



# A violin is a box plot with the density curve wrapped around it: it shows
# WHERE the values pile up, not just the quartiles. Use it when you suspect a
# distribution has more than one lump in it.



# ------------------------------------------------------------------------------
# PART 3 — BAR PLOTS, ggplot2 STYLE                                     (5.4.10)
# ------------------------------------------------------------------------------

# PREDICT FIRST.
#   Monday, barplot() needed table() first. Does geom_bar() need table() too?
#   _______________________________________________________________________

# TODO 3.1  Bar plot of Class counts with ggplot2. No table(), no y in aes().







# TODO 3.2  Add fill = FBoss to the top aes() and run it again.







# TODO 3.3  Which class beats the final boss most often?
#           ______________________________________________________________

# geom_bar() counts for you — that is the "stat" half of a geom, and it is why
# you do not give it a y. This is also why the next line breaks.

# TODO 3.4  Run  ggplot(df, aes(x = Class, y = Magic)) + geom_bar()
#           Copy the last line of the error:
#           ______________________________________________________________



# ==============================================================================
#  LAB 4 — CHAPTER 5 · WHAT IS THIS DATASET ACTUALLY MADE OF?
# ------------------------------------------------------------------------------
#  HOW THIS LAB IS GRADED
#    Completion, in class, no penalty for wrong answers. Finish it, or finish
#    most of it, and you get the credit. This is practice, not a test. Try
#    things. Break things.
#
#  BEFORE YOU START
#    You may use the R Script Grader to find an error in your own code; no
#    other AI assistant is permitted during lab.
#
#  Save your completed script when finished. Anything you do not
#  finish in the room is due by end of day.
#
#  WHAT YOU ARE DOING
#    All week we have looked at Magic and Weapon. There are two more attribute
#    columns we have barely touched. By the end of this lab you will know
#    something about how this dataset was built that is not written down
#    anywhere in the book.
# ==============================================================================

# LAB 1.  Box plot of Armor by Class, using ggplot2. Label it.
#         (Class on x, Armor on y, geom_boxplot.)





#         Which three classes are high on Armor? _______________________
#         Roughly what median do the high ones share? __________________
#         Roughly what median do the low ones share? ___________________


# LAB 2.  Same plot again for Physical.





#         Which three classes are high on Physical? ____________________


# LAB 3.  PREDICT FIRST, then run. Three attempts to colour the boxes blue.
#         Exactly one of them is what the author meant. Write your guess for
#         each BEFORE running anything.
#
#         (a) ggplot(df, aes(Class, Armor)) + geom_boxplot(fill = Class)
#             guess: ______________________________________________
#
#         (b) ggplot(df, aes(Class, Armor)) + geom_boxplot(aes(fill = "blue"))
#             guess: ______________________________________________
#
#         (c) ggplot(df, aes(Class, Armor)) + geom_boxplot(fill = "blue")
#             guess: ______________________________________________
#
#         Now run all three.





#         (a) gave you: ________________________________________________
#         (b) gave you: ________________________________________________
#             What colour are the boxes in (b)? ________________________
#             What does the legend say? ________________________________
#         (c) gave you: ________________________________________________
#
#         (b) is the one to remember. No error, no warning, and the boxes are
#         not blue. Explain in one sentence why aes() did that:
#         ______________________________________________________________
#         ______________________________________________________________




# LAB 4.  Fill this in. Two of the four rows you already have from lecture
#         (Magic on Wednesday and today, Weapon in Part 2). Two you just made.
#         Write HIGH or LOW in every cell.
#
#                       Armor    Weapon   Physical   Magic
#         Battlemage   ______   ______    ______    ______
#         Knight       ______   ______    ______    ______
#         Magician     ______   ______    ______    ______
#         Sorcerer     ______   ______    ______    ______
#         Tank         ______   ______    ______    ______
#         Warrior      ______   ______    ______    ______
#
#         How many HIGHs does each class have? _________________________
#         Does any two classes have the SAME pair of HIGHs? _____________
#         In one sentence: what rule was used to build these six classes?
#         ______________________________________________________________
#         ______________________________________________________________


# FINISHED EARLY?
#   (a) Make one faceted plot that shows the whole table above at once.
#       Hint: facet_wrap(~ Class) on a density plot of Armor is a start.
#       What would you need to change to get all four attributes in?
#
#   (b) Check your rule against the numbers instead of the pictures:
#         tapply(df$Armor, df$Class, median)
#       Run it for all four attributes. Does the table you filled in hold up?
#
#   (c) Nothing in Chapter 5 told you this rule existed. You found it by
#       looking. Write two sentences on what that means for the dataset your
#       group picked for the project.





# ==============================================================================
#  CHAPTER 5 QUICK REFERENCE — keep this
# ------------------------------------------------------------------------------
#  BASE R — fast, for you
#    plot(x, y)   hist(x)   boxplot(y ~ group)   barplot(table(x))
#    main =   xlab =   ylab =
#
#  ggplot2 — layered, for your reader
#    ggplot(df, aes(x = , y = )) + geom_...() + labs(...)
#
#  ONE VARIABLE            geom_histogram(binwidth = )   geom_density()
#  TWO VARIABLES           geom_point()   geom_smooth(method = "lm")
#  NUMBER BY GROUP         geom_boxplot()   geom_violin()
#  COUNTS BY GROUP         geom_bar()          <- no y, it counts for you
#
#  SPLIT INTO PANELS
#    facet_wrap(~ Class)      wrapped block of panels
#    facet_grid(Class ~ .)    one panel per row, stacked
#    facet_grid(. ~ Class)    one panel per column, side by side
#
#  aes() vs NOT aes()
#    in aes()      mapped from a column: color = Class, fill = FBoss
#    outside aes() fixed by you: alpha = 0.2, color = "blue", size = 3
#    in ggplot()   applies to every layer
#    in a geom     applies to that layer only
#
#  ERRORS AND MESSAGES
#    `stat_count()` must only have an x or y aesthetic
#         -> you gave geom_bar() a y. Take it out.
#    `stat_bin()` requires a continuous x aesthetic
#         -> histogram on a text column. You want geom_bar().
#    `stat_bin()` using `bins = 30`                        (message, not error)
#    `geom_smooth()` using formula = 'y ~ x'               (message, not error)
#    empty plot, no error at all
#         -> a missing + at the end of a line
#
#  WHICH PLOT?
#    one number         histogram or density
#    two numbers        scatter, plus a smooth if you want the trend
#    number by group    box plot; violin if you suspect more than one lump
#    category counts    bar plot
#    too much at once   facet it
# ==============================================================================
