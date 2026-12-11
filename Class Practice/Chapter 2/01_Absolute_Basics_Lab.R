# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 2 · The Absolute Basics (Lab)
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along and type your R code on the blank lines under each TODO.
#  - Run one line or block at a time with Ctrl/Cmd + Enter.
#  - PREDICT lines: write your guess in the comment BEFORE you run anything.
#  - QUESTION lines: answer as a comment in your own words.
#
# Name: ______________________   Date: ______________
# =====================================================================


# =====================================================================
# PART 1 · BASIC MATHEMATICS
# =====================================================================

# TODO 1.1  Compute each of the following in R:
#   - 47 plus 68
#   - 250 minus 89
#   - 12 times 15
#   - 144 divided by 9
#   - 2 raised to the 10th power




# TODO 1.2  Use modulus (%%) and integer division (%/%) to find the
# remainder and whole-number quotient of 100 divided by 7.




# PREDICT 1.3  Are  4 ^ 2 ^ 3  and  (4 ^ 2) ^ 3  equal?
#   4 ^ 2 ^ 3   will be  ______
#   (4 ^ 2) ^ 3 will be  ______
#
# TODO 1.4  Run both expressions in R to check your predictions.




# =====================================================================
# PART 2 · VARIABLES AND UPDATING VALUES
# =====================================================================

# TODO 2.1  Create three variables using <- :
#   study_hours  <- 14
#   coffee_price <- 4.65
#   cups         <- 9




# TODO 2.2  Calculate weekly_spend as coffee_price * cups and print it.




# TODO 2.3  Increase cups by 3 (cups <- cups + 3), print cups, and then
# check whether weekly_spend updated automatically or needs to be
# recalculated. Recalculate weekly_spend and print it.




# TODO 2.4  Create a dot-prefixed variable  .secret <- 100  and print it.
# QUESTION 2.5  Does .secret show up in RStudio's Environment pane?
#




# =====================================================================
# PART 3 · DATA TYPES AND class()
# =====================================================================

# TODO 3.1  Check class(study_hours). Create my_name with your name as
# a character string and is_enrolled as TRUE, and check class() on both.




# PREDICT 3.2  What does class() return for each of these?
#   class(TRUE)   ______
#   class("TRUE") ______
#   class(1)      ______
#   TRUE + TRUE   ______
#
# TODO 3.3  Run all four in R to check your predictions.




# =====================================================================
# PART 4 · BOOLEAN COMPARISONS
# =====================================================================

# TODO 4.1  Write logical comparisons to check whether:
#   - study_hours is greater than 10
#   - weekly_spend is less than or equal to 40
#   - cups is not equal to 9
#   - study_hours is equal to 14
#   - 0 is equal to FALSE




# =====================================================================
# PART 5 · BUILT-IN MATHEMATICAL FUNCTIONS
# =====================================================================

# TODO 5.1  Compute weekly_spend / 7 rounded to 2 decimal places using
# round(). Then apply ceiling() and floor() to that rounded value.




# TODO 5.2  Try these math functions:
#   - log(1000, base = 10)
#   - exp(1)
#   - log(exp(3))
#   - sum(study_hours, cups)
#   - prod(cups, coffee_price)
#   - sin(pi / 2) and tan(0)




# =====================================================================
# PART 6 · BASIC SUMMARY FUNCTIONS ON A VECTOR
# =====================================================================

# Already typed for you: daily study hours across one week.
daily_hours <- c(2, 3, 1, 4, 2, 0, 2)

# TODO 6.1  Find the mean(), min(), max(), sum(), and range
# (max - min) of daily_hours.




# =====================================================================
# CHALLENGE · COST PER STUDY HOUR
# =====================================================================

# TODO 7.1  Compute total_cost <- coffee_price * cups. Divide total_cost
# by sum(daily_hours) and round to 2 decimal places. Then test whether
# the cost per study hour is less than $4.




# =====================================================================
# FINISHED EARLY?
# =====================================================================

# TODO 8.1  Predict and then run:
#   class(cups > 10)
#   round(2.5)
#   round(3.5)
#   round(50 / 12, 2)
#   coffee_price < 50 / 12
# QUESTION 8.2  Why did round(2.5) and round(3.5) both give even numbers?
#




# =====================================================================
# QUICK REFERENCE
# =====================================================================
# +  -  *  /  ^       arithmetic (^ is right-associative)
# %%   %/%            remainder (modulus) and integer division
# <-                  assign a value to a variable
# class(x)            check a variable's type (numeric, character, logical)
# ==  !=  <  <=  >  >=  comparisons (return TRUE or FALSE)
# round(), ceiling(), floor(), log(), exp(), sum(), prod(), mean()
# =====================================================================
