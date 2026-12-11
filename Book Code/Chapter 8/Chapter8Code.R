# R From Scratch: An Intro to Data Analytics
# Chapter 8: Loops in R

# For Loops ----

# Print numbers from 1 to 5 using a for loop
for (i in 1:5) {
  print(i)
}
# Note: the loop variable keeps its last value after the loop ends
print(i)

# Iterate over a vector and calculate the square of each element
# Note: avoid naming variables `vector`, `matrix`, or `list` so you do not
# shadow base R function names.
v <- c(1, 2, 3, 4, 5)
for (num in v) {
  squared <- num^2
  print(squared)
}

# While Loops ----
# Tip: if you accidentally start an infinite while loop, press Esc
# (or click the red Stop button in RStudio) to interrupt it.

# Initialize a variable
count <- 1

# Execute the loop while the condition is true
while (count <= 5) {
  print(count)
  count <- count + 1  # Increment the count variable
}

# Loop Control Statements ----

## break Statement ----
# Example of using break statement
for (i in 1:10) {
  if (i == 5) {
    break  # Exit the loop when i equals 5
  }
  print(i)
}

## next Statement ----
# Example of using next statement
for (i in 1:5) {
  if (i %% 2 == 0) {
    next  # Skip even numbers
  }
  print(i)
}

## Order Matters: break Before next (§8.5.4 pitfall) ----
# Goal: print odd numbers from 1 to 10, stopping at 8.
# If `next` skips even numbers first, `i == 8` is NEVER reached (prints 1 3 5 7 9)!
# Check the stop condition BEFORE skipping even numbers:
for (i in 1:10) {
  if (i == 8) {
    break
  }
  if (i %% 2 == 0) {
    next
  }
  print(i)  # Prints 1, 3, 5, 7
}

# Looping Over Data Structures ----

## Looping Over Vectors ----
# Example of looping over a numeric vector using seq_along()
# seq_along(v) safely produces 1:length(v) and returns integer(0) for empty vectors
v <- c(1, 2, 3, 4, 5)
for (idx in seq_along(v)) {
  print(v[idx])
}

## Looping Over Lists ----
# Example of looping over a list
my_list <- list(a = 1, b = c(2, 3), c = "Hello")
for (element in my_list) {
  print(element)
}

## Looping Over Matrices ----
m <- matrix(1:9, nrow = 3, ncol = 3)
for (i in 1:nrow(m)) {
  print(m[i, ])
}

## Looping Over Data Frames ----
# Example of looping over a data frame (rows)
data_frame <- data.frame(x = 1:3, y = c("a", "b", "c"))
for (i in 1:nrow(data_frame)) {
  print(data_frame[i, ])
}

# Advanced Looping Techniques ----

## Nested Loops ----
# Example of nested loops
m <- matrix(1:9, nrow = 3, ncol = 3)
for (i in 1:nrow(m)) {
  for (j in 1:ncol(m)) {
    print(m[i, j])
  }
}

## Conditional Iteration ----
# Example of conditional iteration
v <- 1:10
for (num in v) {
  if (num %% 2 == 0) {
    print(num * 2)
  } else {
    print(num)
  }
}

## Iteration over Multiple Data Structures ----
# Example of iterating over multiple lists simultaneously
list1 <- list(a = 1, b = 2, c = 3)
list2 <- list(d = 4, e = 5, f = 6)
for (i in seq_along(list1)) {
  print(paste(list1[[i]], list2[[i]], sep = ", "))
}

## Simulation: Where Loops Truly Shine ----
# Unlike simple arithmetic (which R can vectorize with ifelse()), a simulation
# where each step depends on the previous result genuinely needs a loop.
# Example: how many rolls of a fair 6-sided die does it take to roll a 6?
set.seed(250)
n_trials <- 1000
rolls_needed <- numeric(n_trials)  # Pre-allocate the result vector

for (trial in seq_len(n_trials)) {
  rolls <- 0
  die <- 0
  while (die != 6) {
    die <- sample(1:6, size = 1)
    rolls <- rolls + 1
  }
  rolls_needed[trial] <- rolls
}

mean(rolls_needed)  # Theoretical expectation is 6

## Iterating with Functional Programming ----

# Example of using lapply for iteration
num_list <- list(a = 1:3, b = 4:6, c = 7:9)
result <- lapply(num_list, sum)
print(result)

# Example of using mapply for iteration
list1 <- list(a = 1:3, b = 4:6, c = 7:9)
list2 <- list(d = 10:12, e = 13:15, f = 16:18)
result <- mapply(sum, list1, list2)
print(result)

