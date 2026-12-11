# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 14 (Sections 14.5.1-14.5.3) · Hypothesis Testing and p-Values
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

# ---- Setup -----------------------------------------------------------
library(dplyr)

# Real restaurant tips data (244 meals).
tips <- read.csv("https://raw.githubusercontent.com/mwaskom/seaborn-data/master/tips.csv")
str(tips)


# =====================================================================
# PART 1 · DO MEN TIP MORE?  (OBSERVED DIFFERENCE)
# =====================================================================

# TODO 1.1  Group `tips` by `sex` and summarise n = n() and mean(tip).




# TODO 1.2  Compute the observed gap `obs` = mean Male tip minus mean
# Female tip. Print `obs`.




# =====================================================================
# PART 2 · COULD CHANCE DO THIS?  (PERMUTATION SHUFFLE)
# =====================================================================

# PREDICT 2.1  If we randomly shuffle the Male/Female labels 1,000 times
# (so sex has NO real link to tip), how often will the random gap be at
# least as large as `obs`?   ______
#
# TODO 2.2  Write a 1,000-iteration loop (after set.seed(123)) that sets
# `shuffled <- sample(tips$sex)` and saves the Male-minus-Female mean
# gap in `gaps[i]`. Then compute sum(abs(gaps) >= obs) and plot hist(gaps).




# =====================================================================
# PART 3 · ONE FUNCTION DOES IT  (TWO-SAMPLE t-TEST)
# =====================================================================

# TODO 3.1  Run a Welch two-sample t-test using the formula interface:
# t.test(tip ~ sex, data = tips)
# Compare its p-value to the fraction you got in Part 2.




# =====================================================================
# PART 4 · 1,000 TESTS WHERE SEX MEANS NOTHING  (FALSE POSITIVES)
# =====================================================================

# PREDICT 4.1  If we run t.test(tips$tip ~ shuffled) 1,000 times on
# shuffled labels, about how many p-values will fall below 0.05?   ______
#
# TODO 4.2  Run a 1,000-iteration loop (after set.seed(123)) saving
# `t.test(tips$tip ~ shuffled)$p.value` into `p[i]`. Check sum(p < 0.05),
# min(p), and draw hist(p).




# =====================================================================
# PART 5 · DOLLARS OR PERCENT?  (CHECK THE QUESTION)
# =====================================================================

# TODO 5.1  Compare average `total_bill` by `sex` and run
# t.test(total_bill ~ sex, data = tips).




# TODO 5.2  Add a tip-percentage column `tips$pct <- 100 * tips$tip / tips$total_bill`.
# Summarise mean(pct) by sex and run t.test(pct ~ sex, data = tips).




# QUESTION 5.3  Why did the conclusion flip between dollars and percent?
#


# TODO 5.4  Your turn: do dinner customers tip more than lunch customers?
# Run t.test() on both `tip ~ time` and `pct ~ time`.




# =====================================================================
# PART 6 · ONE-SAMPLE t-TEST  (IS THE AVERAGE TIP 15%?)
# =====================================================================

# TODO 6.1  Test whether the average tip percentage differs from 15%
# using t.test(tips$pct, mu = 15), and then against mu = 16.




# =====================================================================
# PART 7 · IS IT NORMAL, AND WHAT IF IT ISN'T?  (SHAPIRO & WILCOXON)
# =====================================================================

# TODO 7.1  Plot hist(tips$pct) and inspect the top 3 highest percentages
# with tips |> arrange(desc(pct)) |> head(3).




# TODO 7.2  Run shapiro.test(tips$pct). Then compare the p-values of
# t.test(pct ~ sex, data = tips) and wilcox.test(pct ~ sex, data = tips).




# PREDICT 7.3  What happens if you try t.test(tip ~ day, data = tips)?
# Check table(tips$day) first. Why can't a t-test handle `day`?
#




# =====================================================================
# QUICK REFERENCE
# =====================================================================
# t.test(y ~ group, data = df)       two-sample Welch t-test (2 groups)
# t.test(x, mu = value)              one-sample t-test against a target
# shapiro.test(x)                    normality test
# wilcox.test(y ~ group, data = df)  non-parametric Wilcoxon rank-sum test
# sample(x)                          random permutation of a vector
# =====================================================================
