# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 6 (Sections 6.4.5-6.5) · Variable Scope, Combining Conditionals & Functions, and Lab
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
#  HOW TO USE THIS FILE
#    - First half is together, same as always: TODOs and PREDICTs.
#    - Second half is LAB 5. You work, we walk around.
# ==============================================================================

# Your name:
# Date:


# Already typed for you. Run it.
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")



# ------------------------------------------------------------------------------
# PART 1 — VARIABLE SCOPE                                              (6.4.4)
# ------------------------------------------------------------------------------

# Wednesday's last TODO: the same name x held 20 inside a function and 10
# outside it, at the same moment, with no complaint from R.

# TODO 1.1  Set it up again and run all four lines.
#           x <- 10
#           print_x <- function() { x <- 20; print(x) }
#           print_x()
#           print(x)









# The rule: a variable created INSIDE a function lives and dies inside that
# function. Calling print_x() made a brand new x, printed it, and threw it
# away on the way out. The x in your Environment pane was never touched.

# TODO 1.2  Now delete the inner assignment: make the body just  print(x)
#           with nothing else. Call it. What does it print? __________





# A function can READ what is outside it. It just cannot quietly WRITE there.
# That asymmetry is the whole design: functions can use your data, but calling
# one can never silently change a variable you are relying on.

# TODO 1.3  There is an operator that breaks the rule on purpose:  <<-
#           Set x back to 10, write  bump <- function() { x <<- 20 },
#           call it, and print x.









# TODO 1.4  What is x now? ____________

# Use <<- essentially never. It makes a function that changes the world
# behind your back, and the bug it causes shows up three hundred lines later
# in code that looks fine. It is here so you recognize it in someone else's
# script.



# ------------------------------------------------------------------------------
# PART 2 — COMBINING FUNCTIONS WITH CONDITIONALS                       (6.4.5)
# ------------------------------------------------------------------------------

# Everything so far, in one place: a function whose body is an if/else chain.

# TODO 2.1  Write  convert_grade(grade)  that returns "A" for 90+, "B" for
#           80+, "C" for 70+, "D" for 60+, "F" otherwise. Use return() in
#           each branch.













# TODO 2.2  Call it on 95, 75, and 42.
#             convert_grade(95) ______  (75) ______  (42) ______







# Notice what you just bought. Monday's chain worked on one variable called
# grade and nothing else. This works on any number you hand it, as many times
# as you like, and the logic exists in exactly one place — so when the cutoffs
# change you edit one function instead of hunting through a script.

# TODO 2.3  Inside a function, the else CAN go on its own line — the trap
#           from Monday does not apply here. Reformat convert_grade with
#           every  else  starting a new line and confirm it still runs.
#           Did it work? ________

# R reads the entire function body as one unit before running any of it, so it
# already knows the else is coming. At the top level of a script it does not.
# Keeping  } else {  on one line everywhere means you never have to remember
# which situation you are in.

# TODO 2.4  Now one for the data. Write  threat(armor, magic = 50)  that
#           returns "Fortress" when both are 60 or more, "Wall" when only
#           armor is, "Glass Cannon" when only magic is, and "Balanced"
#           otherwise. Note the default on magic.















# TODO 2.5  Knight's median armor is 74 and median magic is 29. Sorcerer's
#           are 72 and 70. Battlemage's are 28.5 and 69. Run all three and
#           write the answers:
#             Knight ____________  Sorcerer ____________
#             Battlemage ____________







# TODO 2.6  Call  threat(74)  with no second argument. What happens, and
#           what magic value did it use? ______________________________





# ------------------------------------------------------------------------------
# PART 3 — WRITING A FUNCTION WITH AI, AND BREAKING IT                 (6.4.6)
# ------------------------------------------------------------------------------

# Section 6.4.6 asks a model for a Celsius-to-Fahrenheit function that also
# returns advice about the weather. Look at the answer in the book.
#
# It is good code. It also has a gap, and the gap is the kind you will keep
# meeting: the prompt asked for "between 60 and 90" and "between 40 and 60",
# and the code implements those as >= 60 and >= 40. Ranges that share an
# endpoint have to be decided by somebody, and the model decided quietly.

# TODO 3.1  Type the book's temp_message function in, or copy it from 6.4.6.
#           The seams are in Fahrenheit, so test with the Celsius values
#           that land just either side of 90 F and just either side of 60 F:
#             temp_message(32.2)  =  89.96 F  __________________________
#             temp_message(32.3)  =  90.14 F  __________________________
#             temp_message(15.5)  =  59.90 F  __________________________
#             temp_message(15.6)  =  60.08 F  __________________________













# TODO 3.2  You just bracketed the seam without ever landing on it. Now
#           read the code instead of running it. At exactly 90 F, which
#           branch catches it, and is that what the prompt asked for?
#           ______________________________________________________________
#
#           (And notice why you had to read it: 90 F is not a number you can
#           reach exactly by converting a Celsius value, so no amount of
#           testing would have answered this for you.)

# This is the same boundary check you ran on Monday, applied to generated
# code. The model is fast and usually right in the middle of the range. You
# are responsible for the edges, because you are the one who knows which edge
# matters. That is the working division of labor for the rest of the course.



# ==============================================================================
# ==============================================================================
#
#   L A B   5   —   C H A P T E R   6
#   Conditionals and functions on the RPG data
#
#   Save your completed lab script when finished.
#   Anything you do not finish in class is due by the end of the day.
#
#   BEFORE YOU START
#     - This lab is graded on COMPLETION, not correctness. Finish it, or
#       finish most of it, and you have the points. Experiment freely. A
#       broken attempt you fixed is worth more than a blank line.
#     - You may use the R Script Grader to find an error in your own code;
#       no other AI assistant is permitted during lab.
#     - The lecture half used Level, Armor and Magic. The lab uses Weapon
#       and Physical — the two columns we have not touched today.
#
# ==============================================================================
# ==============================================================================


# Already typed for you. Run it if df is not still in your Environment.
# df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")


# ------------------------------------------------------------------------------
# TASK 1 — TAG ALL THOUSAND, THEN LOOK AT IT BY CLASS          (~5 min)
# ------------------------------------------------------------------------------

# 1.1  Use ifelse to tag every character "Armed" when Weapon is 50 or more
#      and "Unarmed" otherwise. Store it in  weapon_tag.



# 1.2  Run  table(df$Class, weapon_tag)



# 1.3  Three classes are mostly Armed and three are mostly Unarmed. Write the
#      three Armed ones here:
#      ________________________  ________________________  ________________



# ------------------------------------------------------------------------------
# TASK 2 — DO IT AGAIN ON Physical, AND FIND THE PATTERN       (~5 min)
# ------------------------------------------------------------------------------

# 2.1  Same idea: tag "Strong" when Physical is 50 or more, else "Weak".
#      Store it in  physical_tag  and run  table(df$Class, physical_tag).





# 2.2  Fill in the grid from your two tables:
#
#                    Armed?        Strong?
#        Battlemage   ______        ______
#        Knight       ______        ______
#        Magician     ______        ______
#        Sorcerer     ______        ______
#        Tank         ______        ______
#        Warrior      ______        ______

# 2.3  One class is Armed AND Strong. Which? ____________________
#      One class is neither. Which? ____________________



# ------------------------------------------------------------------------------
# TASK 3 — PREDICT FIRST: THREE WAYS TO BE WRONG QUIETLY       (~5 min)
# ------------------------------------------------------------------------------

# Two of these three fail LOUDLY, with a message. One fails SILENTLY and hands
# you an answer that looks fine. Predict which is which BEFORE running any of
# them, then run all three.
#
#   (a)  if (df$Weapon >= 50) { "Armed" } else { "Unarmed" }
#        prediction: ______________________________________________
#
#   (b)  ifelse(TRUE, c("Armed", "Armed", "Armed"), "Unarmed")
#        prediction: ______________________________________________
#
#   (c)  switch(df$Class[1], "Knight" = "Defender", "Tank" = "Defender")
#        prediction: ______________________________________________

# 3.1  Run (a). Copy the message: _______________________________________



# 3.2  Run (b). What came back, and how many values? ___________________



# 3.3  Run (c). df$Class[1] is "Magician". What appears on screen?
#      ______________________________________________________________



# 3.4  Which of the three was the silent one — or was it more than one?
#      ______________________________________________________________



# ------------------------------------------------------------------------------
# TASK 4 — WRITE A FUNCTION THAT MAKES A DECISION              (~8 min)
# ------------------------------------------------------------------------------

# 4.1  Write  fighter_style(weapon, physical = 50)  that returns:
#        "Berserker"  when weapon >= 60 AND physical >= 60
#        "Duelist"    when only weapon is 60 or more
#        "Brawler"    when only physical is 60 or more
#        "Support"    otherwise
#      Use an if / else if / else chain with return() in each branch.















# 4.2  These are the median Weapon and Physical for each class. Run your
#      function on all six and fill in the style:
#
#        Battlemage   W 30    P 73    ______________________
#        Knight       W 73    P 27    ______________________
#        Magician     W 74.5  P 28    ______________________
#        Sorcerer     W 27    P 27    ______________________
#        Tank         W 27    P 70    ______________________
#        Warrior      W 75    P 71    ______________________









# 4.3  Exactly one class comes out "Berserker" and exactly one comes out
#      "Support". Which two? ______________________  ______________________

# 4.4  Call it with only one argument:  fighter_style(75)
#      What do you get, and why is that answer not trustworthy here?
#      ______________________________________________________________



# 4.5  Call it with named arguments in the wrong order:
#      fighter_style(physical = 71, weapon = 27)   ______________________



# ------------------------------------------------------------------------------
# FINISHED EARLY?
# ------------------------------------------------------------------------------

# A.  Rewrite fighter_style using nested ifelse instead of if/else if, so it
#     works on the whole column at once: fighter_style_all(df$Weapon,
#     df$Physical). Then run table() on the result. Which style is most
#     common across all 1000 characters?





# B.  Write  role(cls)  using switch, mapping Knight and Tank to "Defender",
#     Magician and Sorcerer to "Caster", Warrior to "Striker", and anything
#     else to "Hybrid". Use the fall-through trick from Wednesday. Test it on
#     "Battlemage" and on "Druid", which is not a class in this data.





# ------------------------------------------------------------------------------
# CHAPTER 6 QUICK REFERENCE — keep this for the homework
# ------------------------------------------------------------------------------
#
#   a & b   a | b   !a           combine and flip logicals; & binds before |
#
#   if (cond) { } else if (c2) { } else { }
#       cond must be ONE TRUE/FALSE. A vector errors. NA errors.
#       } else {  on one line at the top level of a script.
#
#   ifelse(cond, yes, no)        vectorized. Answer is as long as COND.
#                                NA in, NA out.
#
#   switch(x, "a" = 1, "b" = , "c" = 2, default)
#       one value only. "b" = ,  falls through. No match, no default -> NULL,
#       which prints as nothing at all.
#
#   f <- function(a, b = 2) { return(a + b) }
#       defining is not calling
#       last expression returns even without return(); an assignment returns
#         invisibly, which looks like "nothing happened"
#       name your arguments and order stops mattering
#
#   scope    variables made inside a function stay inside it
#            a function can read the outside; <<- writes to it — avoid
#
# ==============================================================================
