# R From Scratch: An Intro to Data Analytics
# Chapter 15: Predictive Analysis

library(ggplot2)
library(dplyr)

# Part 1: Correlation and Linear Regression (StudentWellbeing Dataset) ----

## Warm-Up: Five Students (Hand Formula vs. R) ----
x <- c(5, 6, 7, 8, 9)           # Hours of sleep
y <- c(27, 18, 22, 16, 12)      # Stress score
cor(x, y)
lm(y ~ x)
resid(lm(y ~ x))                # Individual residuals (Y - Y_hat)

## All 120 Students: Does Sleep Predict Stress? ----
# Load StudentWellbeing.csv from GitHub
# (Or read locally if saved in your working directory: wb <- read.csv("StudentWellbeing.csv"))
wb <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2015/StudentWellbeing.csv")
str(wb)

ggplot(wb, aes(x = Sleep, y = Stress)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "More Sleep Predicts Lower Stress, With Wide Individual Spread",
       x = "Average Sleep (hours/night)",
       y = "Perceived Stress Score (0-40)") +
  theme_minimal()

# Note: cor(x, y) == cor(y, x), but lm(y ~ x) is NOT the same as lm(x ~ y)!
# The variable you want to predict ALWAYS goes on the left of `~`.
cor(wb$Sleep, wb$Stress)
cor(wb$Stress, wb$Sleep)

stress_model <- lm(Stress ~ Sleep, data = wb)
summary(stress_model)

# The slope is r converted into the units of Y per unit of X: b = r * (sd_Y / sd_X)
cor(wb$Sleep, wb$Stress) * sd(wb$Stress) / sd(wb$Sleep)

# Standardizing both variables puts the slope back in SD units (equals r)
round(coef(lm(scale(Stress) ~ scale(Sleep), data = wb)), 3)

# Predict for a student sleeping 5 hours, and inspect an individual residual (row 42)
predict(stress_model, newdata = data.frame(Sleep = 5))
wb[42, c("Sleep", "Stress")]
fitted(stress_model)[42]
resid(stress_model)[42]

## Second Example: Social Media Screen Time and Loneliness ----
# Here X = 0 (zero social media) is realistic, so the intercept (~33.98) is meaningful.
ggplot(wb, aes(x = Screen, y = Lonely)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Higher Daily Social Media Use Is Associated With Higher Loneliness",
       x = "Social Media (hours/day)",
       y = "UCLA Loneliness Score (20-80)") +
  theme_minimal()

cor(wb$Screen, wb$Lonely)
lonely_model <- lm(Lonely ~ Screen, data = wb)
summary(lonely_model)
predict(lonely_model, newdata = data.frame(Screen = 4))

## Multiple Regression & Slope vs. Strength ----
# Adding an unrelated predictor (Screen) barely changes R-squared (0.3021 -> 0.3025)
summary(lm(Stress ~ Sleep + Screen, data = wb))

# A steeper slope does NOT mean a stronger relationship (slope depends on units):
# Prosocial ~ Lonely has a much smaller slope (-0.044) than Lonely ~ Screen (+2.67),
# yet nearly the same correlation strength (r = -0.447 vs. +0.452).
cor(wb$Lonely, wb$Prosocial)
summary(lm(Prosocial ~ Lonely, data = wb))

# Part 2: Linear and Logistic Regression on the RPG Dataset ----

# Load the RPG dataset
RPG <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")

## Correlation and Simple Linear Regression ----
ggplot(RPG, aes(x = Magic, y = Level)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  labs(title = "Scatter Plot of Level vs. Magic",
       x = "Magic",
       y = "Level") +
  theme_minimal()

cor(RPG$Level, RPG$Magic)

# Simple linear regression (R-squared ~ 0.26)
lm_model <- lm(Level ~ Magic, data = RPG)
print(summary(lm_model))

## Multiple Linear Regression ----
# Using all four attributes as predictors (R-squared ~ 0.74)
lm_model <- lm(Level ~ Armor + Weapon + Physical + Magic, data = RPG)
print(summary(lm_model))

### Predicting New Values ----
new_data <- data.frame(Armor = 42, Weapon = 66, Physical = 24, Magic = 68)
predict(lm_model, newdata = new_data)

# Predict Level for all characters in the dataset
RPG$Level_predicted <- predict(lm_model)
head(RPG)

## Logistic Regression ----
# Convert logical FBoss (TRUE/FALSE) to numeric 1/0
# Note: FBoss is logical, so compare to TRUE (not "True")!
RPG <- RPG |>
  mutate(FBoss_binary = ifelse(FBoss == TRUE, 1, 0))

ggplot(RPG, aes(x = Level, y = FBoss_binary)) +
  geom_point(alpha = 0.4) +
  stat_smooth(method = "glm", se = FALSE, method.args = list(family = binomial)) +
  labs(title = "Probability of Defeating the Final Boss by Level",
       x = "Level",
       y = "Defeated Final Boss (0 = No, 1 = Yes)") +
  theme_minimal()

# Fit logistic regression
glm_model <- glm(FBoss_binary ~ Level, data = RPG, family = binomial)
print(summary(glm_model))

# Predict probabilities and classify at a 0.5 threshold
RPG$FBoss_prob <- predict(glm_model, type = "response")
RPG$FBoss_predicted <- ifelse(RPG$FBoss_prob > 0.5, 1, 0)

# Calculate classification accuracy
mean(RPG$FBoss_binary == RPG$FBoss_predicted)
