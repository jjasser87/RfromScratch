# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 6 (Sections 6.3.5-6.4.4) · ifelse, switch, and Writing Functions
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
#  HOW TO USE THIS FILE
#    - Type your code on the blank lines under each TODO, as we go.
#    - PREDICT lines: write your guess in the comment BEFORE you run anything.
#    - Monday ended on a refusal: if () could not tag 1000 characters. The
#      first half of today is the answer. The second half is the biggest idea
#      in the chapter — writing your own functions.
# ==============================================================================

# Your name:
# Date:


# Already typed for you. Run it.
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")



# ------------------------------------------------------------------------------
# PART 1 — ifelse: ONE DECISION, A THOUSAND TIMES                      (6.3.5)
# ------------------------------------------------------------------------------

# The shape:
#
#   ifelse(condition, value_if_true, value_if_false)
#
# All three arguments are vectors. R walks down the condition element by
# element and picks from one side or the other each time.

# TODO 1.1  Warm up on five numbers. Run:
#           x <- c(1, 2, 3, 4, 5)
#           ifelse(x > 3, "Yes", "No")





# TODO 1.2  How many values came back? ________  How many went in? ________

# TODO 1.3  Now the thing Monday could not do. Tag all 1000 characters
#           "Veteran" or "Novice" on Level >= 50, and store it in  tier1.



# TODO 1.4  Run  table(tier1)  to see the split.
#           Veteran ________   Novice ________



# One line. A thousand decisions. This is the workhorse of the chapter.

# TODO 1.5  Do the same for armor: tag "Tough" when Armor >= 50, else
#           "Fragile", store it in  armor_tag, and table it.
#           Tough ________   Fragile ________





# ------------------------------------------------------------------------------
# PART 2 — NESTING ifelse FOR MORE THAN TWO OUTCOMES
# ------------------------------------------------------------------------------

# ifelse gives you two outcomes. For four, you put an ifelse where the
# false_value goes — the same trick as an else if chain, written inside out.

# Already typed for you — four levels of nesting is a lot of punctuation and
# the typing is not the lesson. Read it, then run it.
tier <- ifelse(df$Level >= 75, "Elite",
        ifelse(df$Level >= 50, "Veteran",
        ifelse(df$Level >= 25, "Regular", "Novice")))

# TODO 2.1  Run  table(tier).
#           Elite ______  Veteran ______  Regular ______  Novice ______



# TODO 2.2  Trace one value by hand before R tells you. A character at
#           Level 60: which of the three conditions catches it first, and
#           what tag does it get? _______________________________________

# Same rule as Monday's chain: the first TRUE wins. Most demanding condition
# goes first, or everything collapses into one bucket.

# TODO 2.3  Here is the payoff. Cross the tier against who beat the final
#           boss:  table(tier, df$FBoss)



# TODO 2.4  How many Novice characters beat the final boss? ____________
#           How many Elite characters did NOT? ____________

# That is a real finding, and you could not see it in the raw column. You
# manufactured a variable that did not exist in the file, and it separated the
# data cleanly. That is most of what data analysis is.



# ------------------------------------------------------------------------------
# PART 3 — ifelse IS NOT if. THREE WAYS TO FIND THAT OUT
# ------------------------------------------------------------------------------

# PREDICT FIRST.
#
#   ifelse(TRUE, c(1, 2, 3), c(9, 9, 9))
#
#   Your prediction: ____________________________________________________

# TODO 3.1  Run it.



# TODO 3.2  What came back, and how long is it? ________________________

# The length of the ANSWER is the length of the CONDITION. One condition means
# one answer, and the other two values are thrown away without a warning. If
# you want a whole vector back, the condition has to be a whole vector.

# TODO 3.3  Now a missing value. Run:
#           ifelse(c(1, NA, 5) > 3, "Yes", "No")



# TODO 3.4  What is in the middle slot? ____________
#           It is not "No". Why not? __________________________________

# NA > 3 is not FALSE, it is NA — "unknown". R will not guess for you, so the
# answer is NA too. Every time you build a tag with ifelse on real data, check
# for NA before you trust the table().

# TODO 3.5  One more. Run  ifelse(c(TRUE, FALSE, TRUE), c(1, 2, 3, 4, 5), 0)
#           and write down what you get. ______________________________



# ------------------------------------------------------------------------------
# PART 4 — switch: WHEN YOU ARE MATCHING NAMES, NOT TESTING NUMBERS    (6.3.6)
# ------------------------------------------------------------------------------

# Six nested ifelse calls to turn six class names into six role names is
# unreadable. switch is built for exactly that case: one value in, look it up
# in a list of labels, one value out.

# TODO 4.1  Type the book's example (6.3.6): grades <- "C", then switch on it
#           with "A" = "Excellent", "B" = "Good", "C" = "Average",
#           "D" = "Poor", "F" = "Fail".









# TODO 4.2  Change grades to "Z" and run it again. What is printed?
#           ______________________________________________________________



# Nothing. No error, no warning, nothing on screen. switch returns NULL
# invisibly when nothing matches. This is the quietest failure in the chapter.

# TODO 4.3  Prove it is NULL. Store the result in  r  and run  is.null(r).





# TODO 4.4  Give it a default by adding ONE unnamed value at the end, after
#           the "F" line — say "Not a grade". Run it with "Z" again.









# TODO 4.5  Two names, one answer. Add "A" = , on its own (nothing after the
#           equals sign) directly above "B" = "Good", then switch on "A".
#           What do you get? ____________________________________________







# An empty right-hand side means "fall through to the next one". It is how you
# map several inputs to a single output without repeating yourself.

# PREDICT FIRST.
#   switch(c("A", "B"), "A" = 1, "B" = 2)
#   Your prediction: ____________________________________________________

# TODO 4.6  Run it and copy the message.
#           ______________________________________________________________



# switch takes ONE value, like if does. ifelse is the vectorized one. Keep the
# two jobs straight: ifelse tests a condition down a column; switch looks up a
# single label in a table.



# ------------------------------------------------------------------------------
# PART 5 — WRITING YOUR OWN FUNCTIONS                                  (6.4.1)
# ------------------------------------------------------------------------------

# You have called hundreds of functions: mean(), read.csv(), ifelse(). Today
# you write them. The shape:
#
#   name <- function(arg1, arg2) {
#     # body
#     return(something)
#   }
#
# Read that right to left: function(...) { } MAKES a function, and <- stores it
# under a name, exactly the way you stored a number under a name in Chapter 2.

# TODO 5.1  Write  add_numbers  taking x and y, returning their sum.





# TODO 5.2  Run the definition. What appeared in the console? ___________

# Nothing. Defining is not calling. The function is now sitting in your
# Environment pane, top right — look for it under "Functions".

# TODO 5.3  Call it:  add_numbers(5, 10)



# TODO 5.4  Now one that earns its keep. Write  boss_rate(cls) that takes a
#           class name, keeps only that class's rows out of df, and returns
#           the mean of that subset's FBoss column.
#           (Remember from Chapter 3:  df[df$Class == cls, ]  )







# TODO 5.5  Call it on three classes and write the rates down:
#             boss_rate("Knight")     ____________
#             boss_rate("Battlemage") ____________
#             boss_rate("Magician")   ____________







# Three lines of analysis you can now run on any class without retyping the
# logic. That is the whole argument for functions: name it once, trust it
# afterwards.



# ------------------------------------------------------------------------------
# PART 6 — RETURN VALUES                                               (6.4.2)
# ------------------------------------------------------------------------------

# PREDICT FIRST.
#   f <- function(x) { x * 2 }        # note: no return()
#   f(5)
#   Your prediction: ____________________________________________________

# TODO 6.1  Run it.



# A function hands back its last expression whether you write return() or not.
# Both styles are fine. Write return() while you are learning — it says out
# loud what the function is for, and it is the only way to leave early.

# TODO 6.2  Show that code after return() never runs. Write a function whose
#           body is  return(x * 2)  and then  print("you will never see this").







# TODO 6.3  What does  g <- function(x) { y <- x * 2 }  hand back when you
#           call  g(5)  at the console? ________________________________



# An assignment is invisible. The function does return 10 — you can catch it
# with  v <- g(5)  and print v — but it will not show itself. If your function
# "does nothing", this is almost always why.

# TODO 6.4  Prove it. Run  v <- g(5)  then  print(v).





# ------------------------------------------------------------------------------
# PART 7 — DEFAULTS AND NAMED ARGUMENTS                                (6.4.3)
# ------------------------------------------------------------------------------

# TODO 7.1  Write  calculate_area(length = 5, width = 3)  returning length
#           times width, then call it with no arguments at all.







# TODO 7.2  A default makes an argument optional. Call it three ways and
#           write down each answer:
#             calculate_area()                     ________
#             calculate_area(width = 4)            ________
#             calculate_area(width = 4, length = 6) ________







# TODO 7.3  Naming lets you ignore the order. Without naming, order is
#           everything. PREDICT:  calculate_area(4)  gives ____________
#           then run it.



# 12, not 20. The bare 4 went to the FIRST argument, length. Naming arguments
# costs six keystrokes and removes an entire category of silent wrong answers.

# TODO 7.4  One more. What does  calculate_area(wid = 4)  do?
#           ______________________________________________________________



# R matches partial names. Convenient, and a good way to be surprised later
# when someone adds a  width_unit  argument and  wid  stops being unambiguous.
# Type the whole name.



# ------------------------------------------------------------------------------
# FRIDAY PREVIEW
# ------------------------------------------------------------------------------

# TODO 8.1  Run these three lines in order and write down both printed values.
#           x <- 10
#           p <- function() { x <- 20; print(x) }
#           p()
#           print(x)
#
#           inside the function ________   outside afterwards ________







# The same name, two different values, no error. Friday: why that happens, and
# why it is a feature rather than a bug. Then Lab 5.



# ------------------------------------------------------------------------------
# CHAPTER 6 QUICK REFERENCE — part 2
# ------------------------------------------------------------------------------
#
#   ifelse(cond, yes, no)    vectorized; answer is as long as COND
#                            NA in the condition gives NA in the answer
#   nest ifelse in the "no" slot for 3+ outcomes; first TRUE wins
#
#   switch(x, "a" = 1, "b" = 2, default)   one value in, label lookup
#                            no match and no default -> NULL, printed as nothing
#                            "a" = ,  falls through to the next
#                            not vectorized
#
#   f <- function(a, b = 2) { return(a + b) }
#   f(1)        3        b took its default
#   f(1, 5)     6        positional
#   f(b = 5, a = 1)      named, order irrelevant
#   defining != calling; an assignment as the last line returns invisibly
#
# ==============================================================================
