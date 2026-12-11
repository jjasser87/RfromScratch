# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 5 (Sections 5.2-5.3) · Base R Visualization
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
#  HOW TO USE THIS FILE
#    - Type your code on the blank lines under each TODO, as we go.
#    - Data and long function calls are already here. Just run those lines.
#    - PREDICT lines: write your guess in the comment BEFORE you run anything.
#    - Every plot appears in the Plots pane, bottom right. Use the arrows there
#      to page back through plots you have already made.
# ==============================================================================

# Your name:
# Date:



# ------------------------------------------------------------------------------
# PART 1 — THE RPG DATASET                                          (5.2, 5.2.1)
# ------------------------------------------------------------------------------

# Already typed for you. Chapter 4 taught you that read.csv() accepts a URL,
# so nobody has to hunt for a downloaded file. Just run it.
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")

# If the internet is being difficult, download RPG.csv from the book's GitHub
# repository into your working directory and use this line instead:
#   df <- read.csv("RPG.csv")

# TODO 1.1  Before you plot anything, look at what you loaded. Run str(df).
#           How many observations? How many variables? _____________________



# TODO 1.2  Run head(df). Then run dim(df).
#           Which of the seven columns is NOT a number? _____________________



# The seven columns:
#   Armor     armor level            Magic   magic damage
#   Weapon    weapon damage          Level   character level
#   Physical  physical strength      FBoss   defeated the final boss?
#                                    Class   the character's class

# TODO 1.3  What class() does R give the FBoss column? And the Class column?



# PREDICT.  mean(df$FBoss)  will  ____________________________________
#           (error? a number? if a number, roughly what?)

# TODO 1.4  Run it. If it worked, why did it work on a TRUE/FALSE column?



# ------------------------------------------------------------------------------
# PART 2 — SCATTER PLOTS WITH plot()                                     (5.3.1)
# ------------------------------------------------------------------------------

# A scatter plot puts one point per row, positioned by two variables. It is the
# fastest way to ask: do these two things move together?

# TODO 2.1  Make a scatter plot of Level on the x-axis and Magic on the y-axis.
#           Use plot() and the $ operator. Nothing fancy yet.



# TODO 2.2  Now add a title and axis labels with the main, xlab and ylab
#           arguments. Title it "Level vs. Magic".



# NOTE: plot(x, y) — x FIRST, then y. This is the single most common mistake in
#       this section. If the cloud looks like it is on the wrong axes, it is.

# TODO 2.3  Look at your plot. Write what you see in one sentence.
#           As Level goes up, Magic ______________________________________

# TODO 2.4  Now put a number on it. Run cor(df$Level, df$Magic).
#           Does the number agree with your sentence?



# TODO 2.5  Try the same plot for a pair you have NOT looked at:
#           Armor on x, Weapon on y. Label the axes.
#           What does this cloud tell you? ________________________________



# A scatter plot with no pattern in it is not a failure. "These two things have
# nothing to do with each other" is a finding, and you just found it in
# four seconds.



# ------------------------------------------------------------------------------
# PART 3 — plot() CHANGES SHAPE DEPENDING ON WHAT YOU FEED IT      (not in book)
# ------------------------------------------------------------------------------

# PREDICT FIRST. Do not run until you have written your guesses.
#
#   plot(df$Class, df$Magic)   will  _____________________________________
#   hist(df$Class)             will  _____________________________________

# TODO 3.1  Run both. Copy the FIRST LINE of each error message here, exactly:
#           ______________________________________________________________
#           ______________________________________________________________



# TODO 3.2  Class is text. Make a factor version of it in a new column called
#           ClassF, using factor(). Then run  plot(df$ClassF, df$Magic)
#           again.



# Did you get a scatter plot? ____________  What did you get instead?

# The rule: plot() is a GENERIC. It inspects the type of what you hand it and
# picks a plot for you. Two numbers -> scatter. A factor and a number -> box
# plots. Plain text -> it cannot guess, so it fails. Being explicit about your
# column's type is part of plotting.



# ------------------------------------------------------------------------------
# PART 4 — HISTOGRAMS WITH hist()                                        (5.3.2)
# ------------------------------------------------------------------------------

# A histogram answers a one-variable question: how are these values spread out?

# TODO 4.1  Make a histogram of Level, with title "Level Distribution" and
#           the axes labeled Level and Frequency.



# TODO 4.2  Describe the shape in one word. ______________________________

# TODO 4.3  Now make a histogram of Magic, same idea.
#           Is it the same shape as Level? ______________________________



# Two columns in the same file, two completely different shapes. This is why
# you look at every variable instead of assuming.

# TODO 4.4  Run the Level histogram three more times, adding breaks = 3,
#           then breaks = 20, then breaks = 100.



# TODO 4.5  Count the bars you got for breaks = 3. Is it 3?
#           ______________________________________________________________

# It is not. breaks is a SUGGESTION, not an instruction — R rounds to bin edges
# that are round numbers, because 0-10-20 reads better than 0-7.3-14.6. Ask for
# 3 and you get 2. Ask for 7 and you still get 5. If you need exact control you
# hand breaks a vector of edges instead of a single number.

# What breaks does, and what it does not do: it changes how many bars R uses to
# summarize the same numbers. Too few and you hide the shape; too many and you
# are looking at noise. The data never changed.

# TODO 4.6  Which of the four versions would you put in front of someone?
#           ______________________________________________________________



# ------------------------------------------------------------------------------
# PART 5 — BOX PLOTS WITH boxplot()                                      (5.3.3)
# ------------------------------------------------------------------------------

# A box plot squeezes a distribution into five numbers plus outliers.

# TODO 5.1  Make a box plot of Magic, titled "Magic Distribution".



# The five parts, bottom to top:
#   lower whisker  ... 1st quartile  ... MEDIAN ... 3rd quartile ... upper whisker
#   the box spans the 1st to the 3rd quartile — the middle half of the data
#   dots beyond the whiskers are outliers

# TODO 5.2  Get the same five numbers as text: run summary(df$Magic).
#           Median from summary: ________   Median you read off the box: ________



# TODO 5.3  Are there any outlier dots on the Magic box plot? ______________

# TODO 5.4  Now one box plot per class, using the formula form:
#             boxplot(df$Magic ~ df$Class)
#           Six boxes instead of one.



# Note that the formula version accepted the plain text Class column, while
# plot() refused it in Part 3. Read as: "Magic BY Class".

# TODO 5.5  Which class has the LOWEST median Magic? ______________________
#           Which class has an outlier dot? ______________________________



# ------------------------------------------------------------------------------
# PART 6 — BAR PLOTS WITH barplot()                                      (5.3.4)
# ------------------------------------------------------------------------------

# Histograms are for numbers. For a category column you count first, then plot
# the counts.

# PREDICT.  barplot(df$Class)  will  ____________________________________

# TODO 6.1  Run it. Copy the error message here:
#           ______________________________________________________________



# TODO 6.2  Run table(df$Class) on its own and look at what comes back.



# TODO 6.3  Now feed that to barplot(), with a title and axis labels.



# TODO 6.4  Which class is most common, and is it ahead by much?
#           ______________________________________________________________



# The point of Part 6: barplot() wants heights, not raw values. table() is the
# step that turns a column of labels into heights. Miss it and R complains
# about doing arithmetic on text, which is exactly what it was asked to do.



# ------------------------------------------------------------------------------
# CLOSING
# ------------------------------------------------------------------------------

# Everything today took one line. That is the point. These plots are fast,
# ugly, and for YOU — they are how you find out what is in a dataset before you
# have any idea what you want to say about it. Nothing from today goes in your
# project report. Wednesday we start on the plots that do.



# ==============================================================================
#  BASE R PLOTTING QUICK REFERENCE
# ------------------------------------------------------------------------------
#  plot(x, y)              scatter — x FIRST, then y
#  plot(factor, y)         box plots, one per level (generic dispatch)
#  hist(x)                 distribution of ONE number column
#  hist(x, breaks = n)     suggest n bars; changes the picture, not the data
#  boxplot(x)              five-number summary + outliers
#  boxplot(y ~ group)      one box per group; accepts a text column
#  barplot(table(x))       counts of a category column — table() FIRST
#
#  LABELS, on any of them
#    main = "Title"   xlab = "X label"   ylab = "Y label"
#
#  CHECK YOUR PLOT AGAINST NUMBERS
#    summary(x)             min, quartiles, median, mean, max
#    table(x)               counts per category
#    cor(x, y)              -1 to 1; how tightly two numbers move together
#
#  ERRORS YOU SAW TODAY
#    barplot on text   -> non-numeric argument to binary operator
#    hist on text      -> 'x' must be numeric
#    plot on text      -> need finite 'xlim' values
#    All three mean the same thing: that column is not the type this
#    function plots. Check class() first.
# ==============================================================================
