# R From Scratch: An Intro to Data Analytics
# Chapter 10: More Data Wrangling

library(dplyr)
library(tidyr)
library(ggplot2)

# Dealing With Missing Values ----

## NA, NaN, and NULL ----
# NA is a placeholder for a missing value; NULL represents the absence of a value.
# NaN ("Not a Number") arises from undefined math such as 0/0 (note: 1/0 is Inf, not NaN).
length(c(1, NA, 3))    # 3 (NA occupies a slot)
length(c(1, NULL, 3))  # 2 (NULL is dropped)
NA == NA               # NA (use is.na(), never == NA)
1 / 0                  # Inf
0 / 0                  # NaN

## Identifying Missing Values ----
# Create a data frame with missing values
df <- data.frame(
  x = c(1, 2, NA, 4, 5),
  y = c(NA, 2, 3, 4, 5)
)

# Identify missing values in the data frame
is.na(df)

# Identify rows with no missing values
complete.cases(df)

## Removing Missing Values ----
# Remove rows with any missing values using na.omit()
na.omit(df)

# Remove rows with any missing values using complete.cases()
df[complete.cases(df), ]

## Replacing Missing Values (palmerpenguins) ----
# Load palmerpenguins explicitly.
# Note: starting in R 4.5, base R ships its own `datasets::penguins` with
# shorter column names (e.g., `bill_len`, `body_mass`). Calling
# `library(palmerpenguins)` and qualifying `palmerpenguins::penguins` ensures
# you get the full column names used in this chapter regardless of R version.
library(palmerpenguins)
penguins_data <- palmerpenguins::penguins

# Inspect missing values across columns
summary(penguins_data)

# Identify which rows have any missing values
missing_rows <- which(!complete.cases(penguins_data))
print(missing_rows)

# na.omit() vs. drop_na(col):
# na.omit() drops 11 rows (333 left), discarding 9 fully measured birds whose sex is NA.
# drop_na() on a measurement column keeps those 9 birds (342 left).
nrow(na.omit(penguins_data))
nrow(drop_na(penguins_data, body_mass_g))

# Example: mean imputation on measurement columns
# Caution: rows 4 and 272 have NO measurements at all, so filling them with
# column means creates unrealistic synthetic birds and shrinks standard deviation.
# Always ask whether filling is appropriate before imputing!
penguins_filled <- penguins_data
penguins_filled$bill_length_mm[is.na(penguins_filled$bill_length_mm)] <-
  mean(penguins_filled$bill_length_mm, na.rm = TRUE)
penguins_filled$bill_depth_mm[is.na(penguins_filled$bill_depth_mm)] <-
  mean(penguins_filled$bill_depth_mm, na.rm = TRUE)
penguins_filled$flipper_length_mm[is.na(penguins_filled$flipper_length_mm)] <-
  mean(penguins_filled$flipper_length_mm, na.rm = TRUE)
penguins_filled$body_mass_g[is.na(penguins_filled$body_mass_g)] <-
  mean(penguins_filled$body_mass_g, na.rm = TRUE)

summary(penguins_filled)

## Replacing Missing Values with the Last Non-Missing Value ----
# Create a data frame representing ordered patient records
patient_df <- data.frame(
  patient = c("John", NA, NA, NA, NA),
  age = c(25, 25, 25, 26, 26),
  weight = c(150, 165, 160, 170, 168),
  height = c(5.8, NA, NA, NA, NA)
)

# Replace missing values with the last non-missing value using zoo::na.locf()
library(zoo)
patient_df$patient <- na.locf(patient_df$patient)
patient_df$height <- na.locf(patient_df$height)
patient_df

# Note: by default na.locf() drops LEADING NAs, shortening the vector.
# Use na.rm = FALSE to preserve vector length when leading NAs may exist:
na.locf(c(NA, 10, NA, 20), na.rm = FALSE)

# tidyr ----

## Pivot Longer ----
# Load the built-in Iris dataset
data(iris)
head(iris)

# Add a unique row ID (`flower`) before pivoting longer so the data can be
# cleanly pivoted back to wide format later without creating list-columns.
iris_long <- iris |>
  mutate(flower = row_number()) |>
  pivot_longer(
    cols = c(Sepal.Length, Sepal.Width, Petal.Length, Petal.Width),
    names_to = "variable",
    values_to = "value"
  )

# Check the first few rows of the reshaped dataset
head(iris_long)

# Plot the reshaped dataset
ggplot(iris_long, aes(x = variable, y = value, fill = Species)) +
  geom_boxplot() +
  labs(title = "Iris Measurements by Species",
       x = "Variable",
       y = "Value (cm)")

# Because we preserved `flower`, we can pivot back to wide format cleanly:
iris_wide_back <- iris_long |>
  pivot_wider(names_from = variable, values_from = value)
head(iris_wide_back)

## Pivot Wider ----
# Sample long-format temperature data
temperature_data <- tibble(
  Day = c("Monday", "Monday", "Monday", "Tuesday", "Tuesday", "Tuesday"),
  Time = c("Morning", "Noon", "Evening", "Morning", "Noon", "Evening"),
  Temperature = c(68, 75, 70, 67, 76, 71)
)

# Pivot wider using the native pipe |>
wider_temperature_data <- temperature_data |>
  pivot_wider(
    names_from = Time,
    values_from = Temperature
  )

wider_temperature_data

# Join Functions ----

## Runnable Join Examples (Table1 and Table2) ----
t1 <- tibble(Index = c(1, 2, 3), Name = c("Joe", "Jane", "Jack"))
t2 <- tibble(Index = c(1, 2, 4), Age  = c(20, 18, 22))

left_join(t1, t2, by = "Index")
right_join(t1, t2, by = "Index")
inner_join(t1, t2, by = "Index")
full_join(t1, t2, by = "Index")
semi_join(t1, t2, by = "Index")
anti_join(t1, t2, by = "Index")

## Auditing Joins: anti_join() in Both Directions and Duplicate Keys ----
# Audit unmatched keys in both directions before trusting a join:
anti_join(t1, t2, by = "Index")  # Rows in t1 with no match in t2 (Jack)
anti_join(t2, t1, by = "Index")  # Rows in t2 with no match in t1 (Index 4)

# Caution: duplicate keys in the right table silently multiply rows in left_join().
# Always check row counts, or specify relationship = "one-to-one" / "many-to-one".
t2_dup <- tibble(Index = c(1, 2, 2, 4), Age = c(20, 18, 19, 22))
nrow(t1)                               # 3 rows
nrow(left_join(t1, t2_dup, by = "Index", relationship = "one-to-many"))  # 4 rows

## Star Wars Dataset Example (requires optional `starwarsdb` package) ----
if (requireNamespace("starwarsdb", quietly = TRUE)) {
  people <- starwarsdb::people
  species <- starwarsdb::species

  # Join people and species on people$species == species$name
  people |>
    left_join(species, join_by(species == name)) |>
    select(name, species, classification, language) |>
    head() |>
    print()

  # Check for implicit missing values using anti_join()
  people |>
    anti_join(species, join_by(species == name)) |>
    head() |>
    print()

  # Add a row to `people` whose species ("Alien") is missing from `species`
  people <- people |>
    add_row(name = "JJ", species = "Alien")

  people |>
    select(name, species) |>
    tail() |>
    print()

  # anti_join() now reveals the unmatched species
  people |>
    anti_join(species, join_by(species == name)) |>
    distinct(species) |>
    print()
}
