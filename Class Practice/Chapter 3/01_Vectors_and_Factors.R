# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 3 (Section 3.2) · Vectors and Factors
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
#  HOW TO USE THIS FILE
#    - Type your code on the blank lines under each TODO, as we go.
#    - Data that is long to type is already here. Just run those lines.
#    - PREDICT lines: write your guess in the comment BEFORE you run anything.
# ==============================================================================

# Your name:
# Date:



# ------------------------------------------------------------------------------
# PART 1 — CREATING VECTORS                                            (3.2.1)
# ------------------------------------------------------------------------------

# TODO 1.1  Make a numeric vector called  numeric_vector  holding 1 through 5,
#           using c(). Then print it.



# Already typed for you — five fruit names is a lot of quoting. Just run it.
character_vector <- c("apple", "banana", "cherry", "date", "elderberry")
print(character_vector)

# TODO 1.2  Make a logical vector called  logical_vector  with this pattern:
#           TRUE, FALSE, TRUE, FALSE, TRUE. Print it. What does class() say?



# TODO 1.3  Build the SAME thing as numeric_vector using the : operator instead
#           of c(). Call it  sequence  and print it.



# TODO 1.4  Now run a sequence that counts DOWN:  5:-3
#           PREDICT before running — how many elements? ____________________



# NOTE: the : operator only works for numbers.
#       There is no shortcut for character or logical sequences — use c().



# ------------------------------------------------------------------------------
# PART 2 — ONE VECTOR HOLDS ONE TYPE                              (not in book)
# ------------------------------------------------------------------------------

# PREDICT FIRST. Do not run until you have written your guesses.
#
#   class(c(1, "a", TRUE))  will be  ____________________
#   class(c(1, TRUE))       will be  ____________________

# TODO 2.1  Run both of the class() calls above.



# TODO 2.2  Run  c(1, TRUE) + 1
#           What happened to TRUE?



# The rule:  logical  ->  numeric  ->  character
# R never refuses to mix types. It quietly promotes them. This is why class()
# becomes a habit, not a curiosity.



# ------------------------------------------------------------------------------
# PART 3 — VECTORIZED ARITHMETIC                                      (3.2.2.1)
# ------------------------------------------------------------------------------

# Already typed for you. Run these two lines.
x <- c(1, 2, 3, 4, 5)
y <- c(6, 7, 8, 9, 10)

# TODO 3.1  Add x and y. Store it in  addition  and print it.



# TODO 3.2  Convince yourself it is elementwise: run the line below and compare.
#           c(1 + 6, 2 + 7, 3 + 8, 4 + 9, 5 + 10)



# TODO 3.3  Now subtraction, multiplication, division and exponentiation
#           of x and y. Four lines.





# Notice: we have not written a single loop. That is what "vectorized" means.
# Loops arrive in Chapter 8, and you will need them less than you expect.

# TODO 3.4  RECYCLING. Run these two lines and read the second result carefully.
#           c(1, 2, 3, 4, 5, 6) + c(10, 20)
#           c(1, 2, 3, 4, 5)    + c(10, 20)
#
#           The second one prints a WARNING but still gives you an answer.
#           Answers that come with warnings are how silent bugs get into your
#           project. Read your console.





# ------------------------------------------------------------------------------
# PART 4 — COMPARISON OPERATIONS                                      (3.2.2.2)
# ------------------------------------------------------------------------------

# Already typed for you. Run these two lines.
a <- c(1, 3, 5, 7, 9)
b <- c(10, 8, 6, 4, 2)

# TODO 4.1  Is each element of a less than the matching element of b?



# TODO 4.2  Greater than or equal to? Equal to?




# TODO 4.3  Use all() to ask: are ALL elements of a less than 10?
#           Use any() to ask: is ANY element of a equal to 5?





# ------------------------------------------------------------------------------
# PART 5 — ACCESSING ELEMENTS                                          (3.2.3)
# ------------------------------------------------------------------------------

# TODO 5.1  Print the FIRST element of a.
#           Remember: R counts from 1, not 0.



# TODO 5.2  Print every element of a that is greater than 5, using a[ ... ].
#           This is logical indexing, and it is the most useful line today.



# TODO 5.3  Run  a[-1]
#           PREDICT: does this give you the last element, or something else?
#           ____________________





# ------------------------------------------------------------------------------
# PART 6 — FACTORS                                                     (3.2.4)
# ------------------------------------------------------------------------------

# Already typed for you — ten quoted strings is not the lesson. Just run it.
seniority_levels <- c("freshman", "sophomore", "junior", "senior",
                      "sophomore", "junior", "freshman", "senior",
                      "junior", "sophomore")

# TODO 6.1  Turn seniority_levels into a factor called  factor_seniority
#           using factor(). Then print it.



# TODO 6.2  Print the levels with levels(). What order did R choose, and why?



# TODO 6.3  Rebuild the factor so the levels run in the real order:
#           freshman, sophomore, junior, senior.
#           Use the  levels =  argument of factor(). Print levels() again.



# TODO 6.4  Run  as.numeric(factor_seniority)
#           PREDICT what you will see: ____________________



# ------------------------------------------------------------------------------
# THE TRAP — this one will cost you real data one day
# ------------------------------------------------------------------------------

# Already typed for you. Run these three lines in order.
f <- factor(c("10", "20", "30", "20"))
as.numeric(f)
as.numeric(as.character(f))

# TODO 6.5  In one sentence, in a comment right here, say what as.numeric()
#           returned the first time and why it was not 10 20 30 20.
#
#



# ==============================================================================
#  BEFORE YOU LEAVE
#    - Save this file.
#    - Wednesday: matrices, arrays and lists. We reuse nothing from today
#      except the habit of running class() when something looks wrong.
# ==============================================================================
