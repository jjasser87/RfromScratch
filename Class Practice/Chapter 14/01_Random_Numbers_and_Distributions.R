# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 14 (Sections 14.2-14.4) · Random Numbers and Distributions
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter.
#  - PREDICT: write your guess on the blank BEFORE you run the code.
#  - TODO: write the code in the space under the comment.
#  - QUESTION: answer as a comment, in your own words.
#
# Name: ______________________   Date: ______________
# =====================================================================


# =====================================================================
# PART 1 · THE RANDOM SEED  (§14.2)
# =====================================================================

# TODO 1.1  Run rnorm(5) twice in a row. Notice you get different values.




# PREDICT 1.2  Run set.seed(123), then rnorm(5), then rnorm(5) again.
# Will the second rnorm(5) repeat the first?   ______
#
# TODO 1.3  Run set.seed(123), call rnorm(5) twice, then call
# set.seed(123) and rnorm(5) a third time.




# =====================================================================
# PART 2 · FOUR DISTRIBUTION GENERATORS  (§14.2-14.3)
# =====================================================================

# TODO 2.1  With set.seed(123) before each call, generate 10 values from:
#   - Normal:   rnorm(10, mean = 0, sd = 1)
#   - Uniform:  runif(10, min = 0, max = 1)
#   - Binomial: rbinom(10, size = 10, prob = 0.5)
#   - Poisson:  rpois(10, lambda = 1)




# PREDICT 2.2  What is the difference between:
#   rbinom(10, size = 1, prob = 0.5)
#   rbinom(1, size = 10, prob = 0.5)
#   Guess: ________________________________________________________
#
# TODO 2.3  Run both (with set.seed(123)) to check.




# TODO 2.4  Compare mean(rnorm(10)), mean(rnorm(100)), and
# mean(rnorm(10000)). What happens to the sample mean as n grows?




# =====================================================================
# PART 3 · DRAWING CONTINUOUS VS. DISCRETE DISTRIBUTIONS  (§14.3)
# =====================================================================

# TODO 3.1  Draw a histogram of 1,000 standard normal values using
# hist(data, breaks = 30) after set.seed(123).




# TODO 3.2  Now generate 1,000 binomial counts (size = 10, prob = 0.5)
# after set.seed(123). Plot them FIRST with hist(data, breaks = 30),
# then with barplot(table(data)).




# QUESTION 3.3  Why did hist(..., breaks = 30) leave empty gaps on the
# binomial data, and why is barplot(table(data)) better for counts?
#


# TODO 3.4  Run table(rpois(1000, lambda = 1)) with set.seed(123) and
# again with set.seed(456). Does 0 or 1 always have the highest count?




# =====================================================================
# PART 4 · REAL DATA VS. A MODEL  (RPG.csv)
# =====================================================================
# Already typed for you: load RPG.csv from GitHub.
RPG <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")
# Offline fallback: RPG <- read.csv("RPG.csv")

# TODO 4.1  Draw hist(RPG$Level) and hist(RPG$Magic). Compute
# mean(RPG$Level) and sd(RPG$Level).




# TODO 4.2  Simulate 1,000 normal draws with the same mean and SD as
# RPG$Level (mean = 54.1, sd = 18.6) after set.seed(123), and check
# range(fake).
# QUESTION 4.3  What values appear in `fake` that cannot exist in RPG?
#




# =====================================================================
# PART 5 · HOW FAR DOES CHANCE MOVE A MEAN?  (SIMULATION)
# =====================================================================

# TODO 5.1  Draw two groups of 20 from the EXACT SAME population
# (mean = 100, sd = 15) after set.seed(123), and compute mean(a) - mean(b).




# PREDICT 5.2  If we repeat that 1,000 times, how often will the gap
# between two groups from the SAME population exceed 5 points?   ______
#
# TODO 5.3  Write a for loop (1,000 iterations, set.seed(123)) storing
# mean(a) - mean(b) in a pre-allocated vector `diffs <- numeric(1000)`.
# Then check sum(abs(diffs) > 5), sum(abs(diffs) > 10), max(abs(diffs)),
# and draw hist(diffs).




# TODO 5.4  Change both sample sizes from 20 to 200 and re-run the loop.
# QUESTION 5.5  How does sample size change how far chance moves a mean?
#




# =====================================================================
# QUICK REFERENCE
# =====================================================================
# set.seed(123)                        reproducible random draws
# rnorm(n, mean, sd)                   normal (continuous)
# runif(n, min, max)                   uniform (continuous)
# rbinom(n, size, prob)                binomial counts (size = trials)
# rpois(n, lambda)                     Poisson counts (lambda = rate)
# hist(x)                              continuous distribution
# barplot(table(x))                    discrete count distribution
# =====================================================================
