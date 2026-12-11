# R From Scratch: An Intro to Data Analytics
# Chapter 5: Basic Data Visualization

# The RPG Dataset ----
# Load the RPG dataset directly from GitHub
# (Or read locally if RPG.csv is in your working directory: df <- read.csv("RPG.csv"))
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")

# Get the structure of the dataset (note: FBoss is logical TRUE/FALSE)
str(df)

# View the first few rows of the dataset
head(df)

# Basic Data Visualization with Base R ----

## Scatter Plots ----
# Create a scatter plot of Level (x-axis) vs. Magic (y-axis)
plot(df$Level, df$Magic, main = "Magic vs. Level",
     xlab = "Level", ylab = "Magic")

## Histograms ----
# Create a histogram of the 'Level' variable
hist(df$Level, main = "Level Distribution", xlab = "Level", ylab = "Frequency")

## Box Plots ----
# Create a box plot of the 'Magic' variable
# Note: summary(df$Magic) shows median = 48, Q1 = 24, Q3 = 72
summary(df$Magic)
boxplot(df$Magic, main = "Magic Distribution", ylab = "Magic")

## Bar Plots ----
# Create a bar plot of the 'Class' variable
barplot(table(df$Class), main = "Class Distribution",
        xlab = "Class", ylab = "Frequency")

# ggplot2: A More Powerful Visualization Package ----

## The ggplot() function ----
# Load the ggplot2 package (or library(tidyverse) to load all tidyverse packages)
library(ggplot2)

# Create a new ggplot object
ggplot()

# Create a new ggplot object and define the dataset and aesthetics
ggplot(data = df, aes(x = Level, y = Magic))

## Scatter Plots with ggplot2 ----
# Create a scatter plot of Level (x-axis) vs. Magic (y-axis) using ggplot2
ggplot(data = df, aes(x = Level, y = Magic)) +
  geom_point()

### The Smoothed Line Layer ----
# Create a scatter plot of Level vs. Magic with a linear trend line
ggplot(data = df, aes(x = Level, y = Magic)) +
  geom_point() +
  geom_smooth(method = "lm")

### The aes() Function ----
# Color points by Class (one overall trend line)
ggplot(data = df, aes(x = Level, y = Magic)) +
  geom_point(aes(color = Class)) +
  geom_smooth(method = "lm")

# Color trend lines by Class (one trend line per class)
ggplot(data = df, aes(x = Level, y = Magic)) +
  geom_point() +
  geom_smooth(aes(color = Class), method = "lm")

## Histograms with ggplot2 ----
# Create a histogram of the 'Level' variable using ggplot2
ggplot(data = df, aes(x = Level)) +
  geom_histogram()

# Density Plots with ggplot2 ----
# Note: the y-axis is probability density (not probability of an exact value);
# the total area under each density curve equals 1.
ggplot(data = df, aes(x = Level)) +
  geom_density()

# Create a density plot of the 'Level' variable with a fill aesthetic
ggplot(data = df, aes(x = Level)) +
  geom_density(aes(fill = Class))

# Add transparency (alpha) so overlapping curves and background grid lines remain readable
ggplot(data = df, aes(x = Level)) +
  geom_density(aes(fill = Class), alpha = 0.2)

## Faceting ----
### facet_wrap() ----
# Create a faceted density plot of the 'Level' variable using ggplot2
ggplot(data = df, aes(x = Level)) +
  geom_density() +
  facet_wrap(~ Class)

### facet_grid() ----
# Create a faceted scatter plot of Level vs. Magic by Class
ggplot(data = df, aes(x = Level, y = Magic)) +
  geom_point() +
  facet_grid(Class ~ .)

## Box Plots with ggplot2 ----
# Create a box plot of Magic by Class
ggplot(data = df, aes(x = Class, y = Magic)) +
  geom_boxplot()

## Violin Plots with ggplot2 ----
# Create a violin plot of Weapon by Class
# Note: check medians with tapply() — Magician (74.5) is much higher than
# Battlemage (30) and Sorcerer (27), which sit close together
tapply(df$Weapon, df$Class, median)
ggplot(data = df, aes(x = Class, y = Weapon)) +
  geom_violin()

## Bar Plots with ggplot2 ----
# Create a bar plot of the frequency of each class in the dataset
ggplot(data = df, aes(x = Class)) +
  geom_bar()

