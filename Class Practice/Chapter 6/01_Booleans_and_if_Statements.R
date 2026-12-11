# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 6 (Sections 6.2-6.3.3) · Boolean Operators and the if Statement
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
#  HOW TO USE THIS FILE
#    - Type your code on the blank lines under each TODO, as we go.
#    - Data and long setup lines are already here. Just run those.
#    - PREDICT lines: write your guess in the comment BEFORE you run anything.
#    - This is the first chapter where your code makes DECISIONS. Up to now a
#      script did the same thing every time. From today it does different
#      things depending on what is in the data.
# ==============================================================================

# Your name:
# Date:



# ------------------------------------------------------------------------------
# PART 1 — THE BOOLEAN OPERATORS:  &   |   !                             (6.2)
# ------------------------------------------------------------------------------

# Chapter 2 gave you comparisons: >  <  >=  <=  ==  !=
# Each one answers ONE question and hands back TRUE or FALSE.
# Today we start combining those answers.

# Already typed for you. Three variables, run this line.
x <- 5; y <- 10; z <- 15

# TODO 1.1  Ask two questions at once with & (AND): is x greater than 3 AND
#           is y less than 8?



# TODO 1.2  Same two questions with | (OR).



# The rule, in one line each:
#   &  is TRUE only when BOTH sides are TRUE.
#   |  is TRUE when EITHER side is TRUE. Only FALSE when both are FALSE.

# TODO 1.3  Fill in the AND table by running each one. Write the answer in.
#             TRUE  & TRUE   ________
#             TRUE  & FALSE  ________
#             FALSE & TRUE   ________
#             FALSE & FALSE  ________





# TODO 1.4  ! flips a logical value. Run  !TRUE  and then  !(x > 3).



# TODO 1.5  ! also flips a whole vector at once. Run  !c(TRUE, FALSE, TRUE)



# ------------------------------------------------------------------------------
# PART 2 — PRECEDENCE: & HAPPENS BEFORE |                              (6.2.3)
# ------------------------------------------------------------------------------

# PREDICT FIRST.  x is 5, y is 10, z is 15.
#
#   x > 3 | y < 8 & z > 10
#
#   Your prediction: ____________________________________________________
#
#   Careful. Reading it left to right in English gets you the wrong answer.

# TODO 2.1  Run it.



# TODO 2.2  That one is TRUE either way you read it, so it proves nothing.
#           Change the last test to z > 20 and run BOTH of these:
#
#             x > 3 | y < 8 & z > 20
#             (x > 3 | y < 8) & z > 20
#
#           first ____________    second ____________





# Same symbols, same values, two different answers. The rule: & binds tighter
# than |, exactly like × binds tighter than + in arithmetic. R evaluates
#  y < 8 & z > 20  first (FALSE), and is then left with  x > 3 | FALSE, which
# is TRUE. Put the parentheses in and you force the other reading, which is
# FALSE because z is not greater than 20.
#
# You will not remember this rule at 11pm. Use parentheses. Parentheses cost
# you nothing and they make the code say what you meant.



# ------------------------------------------------------------------------------
# PART 3 — THE if STATEMENT                                            (6.3.1)
# ------------------------------------------------------------------------------

# The shape:
#
#   if (condition) {
#     # this runs only when condition is TRUE
#   }
#
# The condition goes in round brackets. The code that might run goes in curly
# braces. If the condition is FALSE, R skips the braces entirely and moves on.

# TODO 3.1  Set  grade <- 80  and write an if statement that prints "Pass"
#           when grade is 60 or more.





# TODO 3.2  Change grade to 45 and run the same if statement again.
#           What is printed? ____________________________________________



# Nothing. Not "Fail", not FALSE, not an error — nothing at all. An if with no
# else is a statement about one case only. It has no opinion about the other.



# ------------------------------------------------------------------------------
# PART 4 — else AND else if                                     (6.3.2, 6.3.3)
# ------------------------------------------------------------------------------

# TODO 4.1  Give the if statement an else branch that prints "Fail".
#           Note where the else goes: on the SAME line as the closing brace.





# TODO 4.2  Now the full letter-grade chain. grade <- 75. Print "A" for 90+,
#           "B" for 80+, "C" for 70+, "D" for 60+, and "F" otherwise.











# TODO 4.3  What did it print for 75? ______________
#           Why did it not also print "D"? ______________________________

# Because the chain stops at the first TRUE. R checks >= 90 (no), >= 80 (no),
# >= 70 (yes) — prints "C" and never looks at the rest. This is why the order
# matters: write the chain from the most demanding condition to the least. Put
# >= 60 first and every passing grade in the course becomes a D.

# TODO 4.4  Prove that to yourself. Reverse the chain so >= 60 is checked
#           first, keep grade at 75, and see what you get. ______________












# ------------------------------------------------------------------------------
# PART 5 — TWO THINGS THAT WILL BITE YOU
# ------------------------------------------------------------------------------

# Already typed for you. Run it.
levels_vec <- c(12, 58, 91, 44)

# PREDICT FIRST.
#   if (levels_vec > 50) { print("high") }
#   Your prediction: ____________________________________________________
#   (Does it print "high"? Does it print four things? Does it fail?)

# TODO 5.1  Run it and copy the message you get, word for word.
#           ______________________________________________________________



# if wants EXACTLY ONE TRUE or FALSE. Hand it four and it refuses. This is the
# single most common error in this chapter, and the fix is Wednesday's lesson.

# TODO 5.2  Try  if (NA) { print("hi") }  and copy that message too.
#           ______________________________________________________________



# ------------------------------------------------------------------------------
# THE else TRAP — worth ninety seconds of your life
# ------------------------------------------------------------------------------

# This is legal:
#
#   if (grade >= 60) {
#     print("Pass")
#   } else {
#     print("Fail")
#   }
#
# This is NOT legal at the top level of a script:
#
#   if (grade >= 60) {
#     print("Pass")
#   }
#   else {
#     print("Fail")
#   }

# TODO 5.3  Type out the SECOND version, run it, and copy the error.
#           ______________________________________________________________









# R reads a script one complete statement at a time. The closing brace ends the
# if, so by the time R reaches the next line the if is finished and a bare else
# makes no sense to it. Keep  } else {  on one line and this never happens.
#
# Confusingly, the same code works fine INSIDE a function, because R reads the
# whole function body before running any of it. We write functions on
# Wednesday. Until then: } else { on one line, always.



# ------------------------------------------------------------------------------
# PART 6 — WRITING A CHAIN WITH AI, AND CHECKING IT                    (6.3.4)
# ------------------------------------------------------------------------------

# Section 6.3.4 hands the letter-grade problem to an AI model and shows what
# came back. Look at it in the book. It is essentially identical to what you
# wrote in TODO 4.2 — which is the point worth noticing.
#
# The code is easy. Knowing whether it is RIGHT is the job, and that part does
# not get delegated. So here is the check you should run on any conditional
# chain, yours or a model's:

# TODO 6.1  Take your TODO 4.2 chain and test it at the BOUNDARIES. Run it
#           with grade set to each of these and write what you get:
#             90 ______   89 ______   80 ______   60 ______   59 ______










# TODO 6.2  Now retype the chain with plain  >  everywhere instead of  >=
#           and run the same five values through it.
#             90 ______   89 ______   80 ______   60 ______   59 ______










# TODO 6.3  Two of the five still come out right. Three change. Which three,
#           and what is the pattern?
#           ______________________________________________________________

# Every exact cutoff moved down a letter, and nothing else did. Off-by-one at
# a boundary is the classic conditional bug: the code runs, no error appears,
# and the only students affected are the ones who landed exactly on a line.
# Testing the edges is how you find it. Testing the middle never will.



# ------------------------------------------------------------------------------
# WHERE THIS IS GOING — one line of setup for Wednesday
# ------------------------------------------------------------------------------

# Already typed for you. Run it. This is the RPG data from Chapter 5.
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")

# TODO 7.1  Confirm what you have: run  dim(df)  and  head(df$Level)



# You now have 1000 characters. Suppose you want to tag every one of them
# "Veteran" or "Novice" depending on Level.

# TODO 7.2  Try to do it with the if statement you learned today.
#           if (df$Level >= 50) { "Veteran" } else { "Novice" }



# Same refusal as TODO 5.1. Everything you learned today decides ONE case.
# Real data arrives a thousand rows at a time.
#
# Wednesday: the tool that decides all thousand at once.



# ------------------------------------------------------------------------------
# CHAPTER 6 QUICK REFERENCE — part 1
# ------------------------------------------------------------------------------
#
#   a & b            TRUE only if both are TRUE
#   a | b            TRUE if either is TRUE
#   !a               flips TRUE and FALSE
#   & before |        use parentheses anyway
#
#   if (cond) { }                     run this when cond is TRUE
#   if (cond) { } else { }            otherwise run that
#   if (c1) { } else if (c2) { } else { }     first TRUE wins, rest skipped
#
#   cond must be ONE TRUE or FALSE — not a vector, never NA
#   } else {   stays on one line
#
# ==============================================================================
