# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 14 (Sections 14.5.5-14.5.6) · ANOVA and MANOVA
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
library(ggplot2)   # diamonds ships with ggplot2

nrow(diamonds)
levels(diamonds$cut)


# =====================================================================
# PART 1 · DOES A BETTER CUT COST MORE?  (ONE-WAY ANOVA)
# =====================================================================

# PREDICT 1.1  Which cut of diamond (Fair -> Ideal) do you expect to
# have the highest average price?   ______
#
# TODO 1.2  Group `diamonds` by `cut` and summarise n = n() and
# price = mean(price).




# TODO 1.3  Fit a one-way ANOVA `model <- aov(price ~ cut, data = diamonds)`.
# Inspect summary(model) and follow up with TukeyHSD(model).




# =====================================================================
# PART 2 · WHY DID IDEAL LOOK CHEAPEST?  (CONFOUNDING)
# =====================================================================

# TODO 2.1  Group `diamonds` by `cut` and summarise mean(carat).
# Plot a boxplot of carat by cut using ggplot2.




# QUESTION 2.2  Why did Ideal diamonds average less than Fair diamonds?
#


# =====================================================================
# PART 3 · COMPARE LIKE WITH LIKE  (1-CARAT DIAMONDS)
# =====================================================================

# TODO 3.1  Filter `diamonds` to `carat == 1` and store the result in `one`.
# Check nrow(one), summarise n and mean(price) by cut, and fit
# `model1 <- aov(price ~ cut, data = one)` with summary(model1).




# =====================================================================
# PART 4 · WHY NOT RUN TEN SEPARATE t-TESTS?  (MULTIPLE TESTING)
# =====================================================================

# PREDICT 4.1  With 5 cuts, there are 10 pairwise t-tests. If we shuffle
# cut labels (no real difference), how often out of 1,000 runs will AT
# LEAST ONE of the 10 t-tests return p < 0.05?   ______
# How often will a single ANOVA return p < 0.05?   ______
#
# Already typed for you: run this simulation and inspect both counts.
set.seed(123)
any_t <- logical(1000)
anova_p <- numeric(1000)
for (i in 1:1000) {
  shuffled <- sample(one$cut)
  p <- pairwise.t.test(one$price, shuffled,
                       p.adjust.method = "none", pool.sd = FALSE)
  any_t[i] <- any(p$p.value < 0.05, na.rm = TRUE)
  anova_p[i] <- summary(aov(one$price ~ shuffled))[[1]][1, 5]
}

# TODO 4.2  Print sum(any_t) and sum(anova_p < 0.05).




# =====================================================================
# PART 5 · WHICH CUTS DIFFER?  (TUKEY HSD)
# =====================================================================

# TODO 5.1  Run TukeyHSD(model1) on the 1-carat diamonds model.
# QUESTION 5.2  Which pairs of cuts differ significantly after adjusting
# for multiple comparisons?
#




# =====================================================================
# PART 6 · TWO-WAY ANOVA  (CUT AND COLOR)
# =====================================================================

# TODO 6.1  Before fitting a two-way ANOVA, ALWAYS check cell counts
# with table(one$cut, one$color). Are there any empty cells?




# TODO 6.2  Fit summary(aov(price ~ cut * color, data = one)).
# QUESTION 6.3  What does the `cut:color` interaction row test?
#




# =====================================================================
# PART 7 · IS CUT ABOUT SHAPE?  (MANOVA)
# =====================================================================

# TODO 7.1  Summarise mean(depth) and mean(table) by cut in `one`, and
# plot ggplot(one, aes(table, depth, color = cut)) + geom_point().




# TODO 7.2  Fit a MANOVA with two outcomes:
# `shape <- manova(cbind(depth, table) ~ cut, data = one)`
# Inspect both summary(shape) and summary.aov(shape).




# =====================================================================
# QUICK REFERENCE
# =====================================================================
# aov(y ~ group, data = df)               one-way ANOVA (3+ groups)
# summary(model)                          ANOVA F-test table
# TukeyHSD(model)                         adjusted pairwise follow-up
# aov(y ~ g1 * g2, data = df)             two-way ANOVA with interaction
# table(df$g1, df$g2)                     check cell counts before 2-way ANOVA
# manova(cbind(y1, y2) ~ group, data = df)  MANOVA (multiple outcomes)
# summary.aov(manova_model)               per-outcome follow-up tables
# =====================================================================
