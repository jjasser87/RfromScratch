# R From Scratch: An Intro to Data Analytics
# Chapter 14: Basics of Statistical Modeling

library(ggplot2)
library(dplyr)

# Random Numbers ----

## From a Normal Distribution ----
set.seed(123)
data <- rnorm(10, mean = 0, sd = 1)
print(data)
sprintf("The mean is %f", mean(data))
sprintf("The standard deviation is %f", sd(data))

## From a Uniform Distribution ----
set.seed(123)
data <- runif(10, min = 0, max = 1)
print(data)
sprintf("The mean is %f", mean(data))

## From a Binomial Distribution ----
# Note: `size` is the number of trials per draw (size = 1 is a Bernoulli trial).
set.seed(123)
data <- rbinom(10, size = 10, prob = 0.5)
print(data)

## From a Poisson Distribution ----
# Note: a Poisson distribution is discrete and always right-skewed
# (skewness decreases as lambda increases).
set.seed(123)
data <- rpois(10, lambda = 1)
print(data)

# Types of Distributions ----

## Normal Distribution (Continuous) ----
set.seed(123)
data <- rnorm(1000, mean = 0, sd = 1)
hist(data, breaks = 30, col = "grey50", main = "Normal Distribution",
     xlab = "Value", ylab = "Frequency")

## Uniform Distribution (Continuous) ----
set.seed(123)
data <- runif(1000, min = 0, max = 1)
hist(data, breaks = 30, col = "grey50", main = "Uniform Distribution",
     xlab = "Value", ylab = "Frequency")

## Binomial Distribution (Discrete Counts -> use barplot(table(...))) ----
set.seed(123)
data <- rbinom(1000, size = 10, prob = 0.5)
barplot(table(data), col = "grey50", main = "Binomial Distribution (size = 10, prob = 0.5)",
        xlab = "Number of Successes", ylab = "Frequency")

## Poisson Distribution (Discrete Counts -> use barplot(table(...))) ----
set.seed(123)
data <- rpois(1000, lambda = 1)
barplot(table(data), col = "grey50", main = "Poisson Distribution (lambda = 1)",
        xlab = "Count", ylab = "Frequency")

# Sampling Variation and What a p-Value Means (Simulation) ----
# Draw two groups from the EXACT SAME population 1,000 times.
# Even when the true difference is zero, ~5% of tests return p < 0.05 by chance!
set.seed(123)
p_vals <- numeric(1000)
mean_diffs <- numeric(1000)

for (i in seq_len(1000)) {
  g1 <- rnorm(20, mean = 100, sd = 15)
  g2 <- rnorm(20, mean = 100, sd = 15)
  mean_diffs[i] <- mean(g1) - mean(g2)
  p_vals[i] <- t.test(g1, g2)$p.value
}

mean(abs(mean_diffs) > 5)  # Fraction of random gaps larger than 5
sum(p_vals < 0.05)         # False positives out of 1,000 (~50 expected at alpha = 0.05)
min(p_vals)

# Tiny effect, huge sample size: statistical significance != practical importance
set.seed(123)
big_a <- rnorm(100000, mean = 100.0, sd = 15)
big_b <- rnorm(100000, mean = 100.3, sd = 15)
t.test(big_a, big_b)       # Tiny 0.3 difference, yet tiny p-value!

# Inferential Statistics ----

## Test of Means ----

### One-Sample t-Test ----
set.seed(123)
data <- rnorm(100, mean = 0, sd = 1)
t_test <- t.test(data, mu = 0)
print(t_test)

### Two-Sample t-Test (Welch by default in R) ----
set.seed(123)
data1 <- rnorm(100, mean = 0, sd = 1)
data2 <- rnorm(100, mean = 1, sd = 1)
t_test <- t.test(data1, data2)
print(t_test)

df <- data.frame(
  value = c(data1, data2),
  group = factor(rep(c("Group 1", "Group 2"), each = 100))
)

ggplot(df, aes(x = value, fill = group)) +
  geom_density(alpha = 0.5) +
  labs(title = "Two-Sample t-Test", x = "Value", y = "Density") +
  geom_vline(xintercept = mean(data1), linetype = "dashed", color = "red") +
  geom_vline(xintercept = mean(data2), linetype = "dashed", color = "blue") +
  theme_minimal()

## Non-Parametric Tests ----

### Shapiro-Wilk Test ----
# Note: Shapiro-Wilk power grows rapidly with sample size; inspect plots too.
set.seed(123)
data <- runif(100, min = 0, max = 1)
shapiro_test <- shapiro.test(data)
print(shapiro_test)

### Wilcoxon Rank-Sum Test ----
# Compares the locations of two distributions without assuming normality.
# R's W is the count of pairs where group 1 exceeds group 2.
set.seed(123)
data1 <- runif(100, min = 0, max = 1)
data2 <- runif(100, min = 0.5, max = 1.5)
wilcox_test <- wilcox.test(data1, data2)
print(wilcox_test)

df <- data.frame(
  value = c(data1, data2),
  group = factor(rep(c("Group 1", "Group 2"), each = 100))
)

ggplot(df, aes(x = value, fill = group)) +
  geom_density(alpha = 0.5) +
  labs(title = "Wilcoxon Rank-Sum Test", x = "Value", y = "Density") +
  geom_vline(xintercept = mean(data1), linetype = "dashed", color = "red") +
  geom_vline(xintercept = mean(data2), linetype = "dashed", color = "blue") +
  theme_minimal()

## Proportion Tests ----

### Chi-Square Test ----
# Note: for 2x2 tables, R applies Yates' continuity correction by default.
tab <- matrix(c(10, 20, 30, 40), nrow = 2)
colnames(tab) <- c("Group1", "Group2")
rownames(tab) <- c("Outcome1", "Outcome2")
print(tab)

chisq_test <- chisq.test(tab)
print(chisq_test)

### Fisher's Exact Test (for small expected counts) ----
tab_small <- matrix(c(1, 0, 0, 2), nrow = 2)
colnames(tab_small) <- c("Group1", "Group2")
rownames(tab_small) <- c("Outcome1", "Outcome2")
print(tab_small)

# chisq.test(tab_small) warns that the approximation may be incorrect; use fisher.test()
fisher_result <- fisher.test(tab_small)
print(fisher_result)

## ANOVA ----

### One-Way ANOVA + Tukey Post-Hoc Follow-Up ----
set.seed(123)
# Generate blood pressure data from three normal distributions
data1 <- rnorm(100, mean = 120, sd = 10)
data2 <- rnorm(100, mean = 130, sd = 10)
data3 <- rnorm(100, mean = 140, sd = 10)

df <- data.frame(
  value = c(data1, data2, data3),
  group = factor(rep(c("Group 1", "Group 2", "Group 3"), each = 100))
)

anova_test <- aov(value ~ group, data = df)
print(summary(anova_test))

# ANOVA only tells you that AT LEAST ONE group differs; TukeyHSD() shows which pairs differ
print(TukeyHSD(anova_test))

### Two-Way ANOVA (Fixed Group Labeling) ----
set.seed(123)
# Six 50-patient blocks: Drugs 1-3 for Young, then Drugs 1-3 for Old
data1_young <- rnorm(50, mean = 120, sd = 10)
data2_young <- rnorm(50, mean = 130, sd = 10)
data3_young <- rnorm(50, mean = 140, sd = 10)

data1_old <- rnorm(50, mean = 125, sd = 10)
data2_old <- rnorm(50, mean = 135, sd = 10)
data3_old <- rnorm(50, mean = 145, sd = 10)

# Match the exact 6 x 50 block order so every Drug x Age cell has 50 patients
df <- data.frame(
  value = c(data1_young, data2_young, data3_young, data1_old, data2_old, data3_old),
  group = factor(rep(rep(c("Drug 1", "Drug 2", "Drug 3"), 2), each = 50)),
  age = factor(rep(c("Young", "Old"), each = 150))
)

# Verify balanced 50-per-cell design before fitting
print(table(df$group, df$age))

anova_two_way <- aov(value ~ group * age, data = df)
print(summary(anova_two_way))

## MANOVA (Fixed Group Labeling) ----
set.seed(123)
data1_young_bp <- rnorm(50, mean = 120, sd = 10)
data2_young_bp <- rnorm(50, mean = 130, sd = 10)
data3_young_bp <- rnorm(50, mean = 140, sd = 10)

data1_old_bp <- rnorm(50, mean = 125, sd = 10)
data2_old_bp <- rnorm(50, mean = 135, sd = 10)
data3_old_bp <- rnorm(50, mean = 145, sd = 10)

data1_young_hr <- rnorm(50, mean = 70, sd = 5)
data2_young_hr <- rnorm(50, mean = 75, sd = 5)
data3_young_hr <- rnorm(50, mean = 80, sd = 5)

data1_old_hr <- rnorm(50, mean = 72, sd = 5)
data2_old_hr <- rnorm(50, mean = 77, sd = 5)
data3_old_hr <- rnorm(50, mean = 82, sd = 5)

df <- data.frame(
  blood_pressure = c(data1_young_bp, data2_young_bp, data3_young_bp,
                     data1_old_bp, data2_old_bp, data3_old_bp),
  heart_rate = c(data1_young_hr, data2_young_hr, data3_young_hr,
                 data1_old_hr, data2_old_hr, data3_old_hr),
  group = factor(rep(rep(c("Drug 1", "Drug 2", "Drug 3"), 2), each = 50)),
  age = factor(rep(c("Young", "Old"), each = 150))
)

print(table(df$group, df$age))

manova_test <- manova(cbind(blood_pressure, heart_rate) ~ group * age, data = df)
print(summary(manova_test))
print(summary.aov(manova_test))

# Real-Data Examples Using the RPG Dataset (Formula Interface) ----
RPG <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")

# Two-sample t-test using formula syntax: outcome ~ group
t.test(Level ~ FBoss, data = RPG)

# Borderline comparison: Battlemage vs. Knight Level (t-test vs. Wilcoxon)
bm_kn <- RPG |> filter(Class %in% c("Battlemage", "Knight"))
t.test(Level ~ Class, data = bm_kn)
wilcox.test(Level ~ Class, data = bm_kn)

# One-way ANOVA across all six classes + TukeyHSD follow-up
rpg_aov <- aov(Level ~ Class, data = RPG)
summary(rpg_aov)
TukeyHSD(rpg_aov)

# Chi-square test of independence: Class vs. Final Boss victory
chisq.test(table(RPG$Class, RPG$FBoss))

# Small-count subset (Level >= 70): Fisher's exact test when expected counts are small
high_lvl <- RPG |> filter(Level >= 70)
fisher.test(table(high_lvl$Class, high_lvl$FBoss))
