# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 15 (Sections 15.2-15.3) · Correlation and Linear Regression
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
library(ggplot2)
library(dplyr)

# Load the StudentWellbeing dataset (120 students, 8 columns, 0 NAs).
wb <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2015/StudentWellbeing.csv")
# Offline fallback: wb <- read.csv("StudentWellbeing.csv")


# =====================================================================
# PART 1 · FIVE STUDENTS, BY HAND AND IN R  (§15.2-15.3.1)
# =====================================================================
# Already typed for you: 5 students' average sleep (x) and stress (y).
x <- c(5, 6, 7, 8, 9)
y <- c(27, 18, 22, 16, 12)

# TODO 1.1  Compute cor(x, y), fit lm(y ~ x), and inspect resid(lm(y ~ x)).




# QUESTION 1.2  Student C sleeps 7 hours and scored 22 on stress, while
# the line predicts 19.0. What is Student C's residual (with sign), and
# what does it mean?
#


# =====================================================================
# PART 2 · ALL 120 STUDENTS: DOES SLEEP PREDICT STRESS?
# =====================================================================

# PREDICT 2.1  A student sleeps 5 hours/night. Before running any model,
# guess her Perceived Stress score (0-40 scale):   ______

# TODO 2.2  Plot Sleep (x) vs. Stress (y) with geom_point() and a
# straight regression line: geom_smooth(method = "lm", se = FALSE).




# TODO 2.3  Compute cor(wb$Sleep, wb$Stress) and cor(wb$Stress, wb$Sleep).
# Notice both return the same number — correlation has no direction.




# TODO 2.4  Fit `model <- lm(Stress ~ Sleep, data = wb)` and run
# summary(model).
# Remember: the variable you want to PREDICT goes on the LEFT of `~`.




# QUESTION 2.5  From summary(model), write:
#   - Equation:     Stress_hat = ______ + (______) * Sleep
#   - R-squared:    ______  (what percentage of stress variation is UNEXPLAINED?)
#   - Slope p-value: ______  (what null hypothesis does this test?)
#


# TODO 2.6  Verify that the slope equals r * (sd_Y / sd_X) by running:
#   cor(wb$Sleep, wb$Stress) * sd(wb$Stress) / sd(wb$Sleep)
# Then check the standardized slope using scale():
#   round(coef(lm(scale(Stress) ~ scale(Sleep), data = wb)), 3)




# TODO 2.7  Use predict(model, newdata = data.frame(Sleep = 5)) to check
# your guess from PREDICT 2.1. Then inspect participant 42:
#   wb[42, c("Sleep", "Stress")]
#   fitted(model)[42]
#   resid(model)[42]




# =====================================================================
# PART 3 · YOUR TURN: DOES SOCIAL MEDIA PREDICT LONELINESS?
# =====================================================================

# TODO 3.1  Plot Lonely (y) against Screen (x) with geom_point() and
# geom_smooth(method = "lm", se = FALSE).




# TODO 3.2  Compute cor(wb$Screen, wb$Lonely), fit
# `model2 <- lm(Lonely ~ Screen, data = wb)`, and run summary(model2).




# TODO 3.3  Predict loneliness for someone spending 4 hours/day on
# social media using predict().




# QUESTION 3.4  In Part 2 (Sleep -> Stress), the intercept (~40.86) was
# impossible (nobody sleeps 0 hours, and the scale max is 40). Is the
# intercept in Part 3 (Screen -> Lonely) meaningful? Why or why not?
#


# =====================================================================
# PART 4 · MULTIPLE REGRESSION AND SLOPE VS. STRENGTH
# =====================================================================

# TODO 4.1  Add Screen as a second predictor of Stress:
#   summary(lm(Stress ~ Sleep + Screen, data = wb))
# How much did R-squared change compared to Part 2?




# TODO 4.2  Fit summary(lm(Prosocial ~ Lonely, data = wb)) and compute
# cor(wb$Lonely, wb$Prosocial).
# QUESTION 4.3  Why is the slope (-0.044) 61 times smaller than
# Screen -> Lonely (+2.67), even though |r| is almost identical (~0.45)?
#




# =====================================================================
# PART 5 · BONUS: LOGISTIC REGRESSION PREVIEW  (§15.3.2, RPG.csv)
# =====================================================================
# Already typed for you: load RPG.csv and convert logical FBoss to 1/0.
RPG <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")
RPG <- RPG |> mutate(FBoss_binary = ifelse(FBoss == TRUE, 1, 0))

# TODO 5.1  Fit `glm_model <- glm(FBoss_binary ~ Level, data = RPG, family = binomial)`
# and inspect summary(glm_model).




# TODO 5.2  Predict win probabilities with predict(glm_model, type = "response"),
# classify at > 0.5, and compute classification accuracy:
# mean(RPG$FBoss_binary == predicted).




# =====================================================================
# QUICK REFERENCE
# =====================================================================
# cor(x, y)                                     Pearson correlation r
# model <- lm(y ~ x, data = df)                 simple linear regression
# lm(y ~ x1 + x2, data = df)                    multiple linear regression
# summary(model)                                estimates, p-values, R^2
# fitted(model) / resid(model)                  predicted values / residuals
# predict(model, newdata = data.frame(x = 5))   predict for new X values
# glm(y ~ x, data = df, family = binomial)      logistic regression (0/1)
# =====================================================================
