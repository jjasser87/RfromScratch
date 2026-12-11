# R From Scratch: An Intro to Data Analytics
# Chapter 7: Data Manipulation With dplyr

# The RPG Dataset Again...
# Load the RPG dataset and store it in a variable called df
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")

# Load the dplyr library (requires R >= 4.1 for the native pipe |>)
# Note: attaching dplyr prints a startup message that filter() and lag() mask
# functions from the stats package; this is normal, not an error.
library(dplyr)

# Row Based Operations ----

## Filtering Rows ----
# Filter the RPG dataset to include only characters with a level greater than
# or equal to 70
df |>
  filter(Level >= 70) |>
  head()

# Filter the RPG dataset to include only characters with a level greater than
# or equal to 70 and are of class Magician
df |>
  filter(Level >= 70, Class == "Magician") |>
  head()

# Filter for multiple matching values using %in%
# Avoid Class == c("Magician", "Sorcerer"), which recycles and silently drops rows
df |>
  filter(Class %in% c("Magician", "Sorcerer")) |>
  nrow()

## Selecting Rows ----
# Select the first 5 rows of the RPG dataset
df |>
  slice(1:5)

# Select the 1st, 3rd, and 5th rows of the RPG dataset
df |>
  slice(c(1, 3, 5))

## Rearranging Rows ----
# Reorder the RPG dataset to display the characters in ascending order
# of their Level
df |>
  arrange(Level) |>
  head()

# Reorder the RPG dataset to display the characters in descending order
# of their Level
df |>
  arrange(desc(Level)) |>
  head()

# Column Based Operations ----

## Selecting Columns ----
# Select the Level, FBoss, and Class columns from the RPG dataset
df |>
  select(Level, FBoss, Class) |>
  head()

## Renaming Columns ----
# Rename the FBoss column to FinalBoss in the RPG dataset
df |>
  rename(FinalBoss = FBoss) |>
  head()

# Rename the FBoss column to FinalBoss in the RPG dataset
# and store the result in the original dataset
df <- df |>
  rename(FinalBoss = FBoss)

# Print the column names of the RPG dataset
names(df)

# Select the Level, FinalBoss, and Class columns and rename FinalBoss to FBoss.
df |>
  select(Level, FBoss = FinalBoss, Class) |>
  head()

## Adding or Modifying Columns ----
# Add a new column to the RPG dataset that contains the average of
# all four attributes of the characters
df |>
  mutate(AvgAttr = (Armor + Weapon + Physical + Magic) / 4) |>
  head()

# Recreate the AvgAttr column and classify characters as Strong or Weak
# If the character's average attributes are greater than or equal to 50,
# the character is Strong; otherwise, the character is Weak.
df |>
  mutate(AvgAttr = (Armor + Weapon + Physical + Magic) / 4,
         ChrStr = ifelse(AvgAttr >= 50, "Strong", "Weak")
  ) |>
  head()

# Summary Operations ----

## Summarizing Data ----
# Calculate the average level of the characters in the RPG dataset
df |>
  summarize(AvgLevel = mean(Level))

# Calculate the average Level and the median Magic power of the characters
# in the RPG dataset
df |>
  summarize(AvgLevel = mean(Level), MedianMagic = median(Magic))

## Group-wise Operations ----
# Calculate the average level and character count (n()) for each class
df |>
  group_by(Class) |>
  summarize(Count = n(), AvgLevel = mean(Level))

# Calculate the average level for each class and FinalBoss outcome
# Note: without .groups = "drop", summarize() prints an informational message
# (not a warning) and keeps the output grouped by Class.
df |>
  group_by(Class, FinalBoss) |>
  summarize(Count = n(), AvgLevel = mean(Level), .groups = "drop")

# Handling missing values in summarize() with na.rm = TRUE
sample_scores <- data.frame(
  Class = c("Magician", "Magician", "Warrior", "Warrior"),
  Score = c(80, NA, 70, 90)
)
sample_scores |>
  group_by(Class) |>
  summarize(AvgScore = mean(Score, na.rm = TRUE))

# Using All The Functions Together ----

# Filter the characters that have a level greater than 50
# Select the Level, Class, Physical, and FinalBoss columns and rename
# FinalBoss to FBoss
# Calculate the average Physical strength of the characters for each class
# Add a new column that classifies if a class is Physical dependent based on
# whether AvgPhysical is less than 50
# Filter to display only classes that are NOT PhysDep and beat the final boss
# Note: FBoss is logical (TRUE/FALSE), so compare to TRUE (not "True")
# Arrange by their AvgPhysical in descending order
df |>
  filter(Level > 50) |>
  select(Level, Class, Physical, FBoss = FinalBoss) |>
  group_by(Class, FBoss) |>
  summarize(AvgPhysical = mean(Physical), .groups = "drop") |>
  mutate(PhysDep = ifelse(AvgPhysical < 50, "No", "Yes")) |>
  filter(PhysDep == "No", FBoss == TRUE) |>
  arrange(desc(AvgPhysical))
