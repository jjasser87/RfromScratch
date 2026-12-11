# R From Scratch: An Intro to Data Analytics
# Chapter 6: Conditional Statements and Functions

# Boolean Operators and Precedence ----
x <- 5
y <- 6
z <- 15

# Element-wise logical operators: & (AND), | (OR), ! (NOT)
# Note: && and || are for single logical values only (in R 4.3+, passing a
# vector of length > 1 to && or || raises an error).
x > 3 & y < 8
x > 10 | y < 8
!(x > 10)

# Operator precedence: & binds tighter than |
# Without parentheses, R evaluates: (x > 3) | ((y < 8) & (z > 20)) -> TRUE
x > 3 | y < 8 & z > 20
# With parentheses, R evaluates: ((x > 3) | (y < 8)) & (z > 20) -> FALSE
(x > 3 | y < 8) & z > 20

# Conditional Statements ----

## The if Statement ----
# Note: if() requires a SINGLE logical value (length == 1).
# Passing a vector of length > 1 causes an error ("the condition has length > 1").
# Use ifelse() when working with vectors.
grade <- 80

# Check if grade is greater than or equal to 60
if (grade >= 60) {
  print("Pass")
}

## The else Statement ----
# Define a variable
grade <- 50

# Check if grade is greater than or equal to 60
if (grade >= 60) {
  print("Pass")
} else {
  print("Fail")
}

## The else if Statement ----
# Define a variable
grade <- 75

# Print a letter grade based on the numeric grade
if (grade >= 90) {
  print("A")
} else if (grade >= 80) {
  print("B")
} else if (grade >= 70) {
  print("C")
} else if (grade >= 60) {
  print("D")
} else {
  print("F")
}

## The ifelse Function ----
# Define a vector
x <- c(1, 2, 3, 4, 5)

# Check if each element of x is greater than 3
ifelse(x > 3, "Yes", "No")

# Define a vector of grades
grades <- c(75, 85, 95, 65, 55)

# Print a letter grade based on the numeric grade
ifelse(grades >= 90, "A",
       ifelse(grades >= 80, "B",
              ifelse(grades >= 70, "C",
                     ifelse(grades >= 60, "D", "F"))))


## The switch Function ----
# Define a letter grade
letter_grade <- "C"

# Print a grade category based on the letter grade
# Note: an unnamed final value acts as a default when no case matches.
# Without a default, an unmatched input returns NULL invisibly.
switch(letter_grade,
       "A" = "Excellent",
       "B" = "Good",
       "C" = "Average",
       "D" = "Poor",
       "F" = "Fail",
       "Invalid grade")

# Empty right-hand sides fall through to the next non-empty case:
switch("B",
       "A" = ,
       "B" = "Honor Roll",
       "C" = "Passing",
       "Needs Improvement")

# Functions ----

## Creating Functions ----
# Create a function to add two numbers
add_numbers <- function(x, y) {
  result <- x + y
  return(result)
}

# Call the add_numbers function
add_numbers(5, 10)

## Providing Default Values ----
# Create a function to calculate the area of a rectangle
calculate_area <- function(length = 5, width = 3) {
  area <- length * width
  return(area)
}

# Call the calculate_area function
calculate_area()

# Call the calculate_area function with the width argument specified
calculate_area(width = 4)

# Call the calculate_area function with the arguments specified in any order
calculate_area(width = 4, length = 6)

## Variable Scoping ----
# Define a variable
x <- 10

# Create a function that defines a variable with the same name
print_x <- function() {
  x <- 20
  print(x)
}

# Call the print_x function
print_x()

# Print the value of the variable x
print(x)

## Combining Functions and Conditional Statements ----
# Create a function to convert a numeric grade to a letter grade
convert_grade <- function(grade) {
  if (grade >= 90) {
    return("A")
  } else if (grade >= 80) {
    return("B")
  } else if (grade >= 70) {
    return("C")
  } else if (grade >= 60) {
    return("D")
  } else {
    return("F")
  }
}

# Call the convert_grade function
convert_grade(75)

## Input Validation with warning() ----
# Return NULL with a warning instead of failing when input is empty or non-numeric
calculate_average <- function(values) {
  if (!is.numeric(values) || length(values) == 0) {
    warning("Input must be a non-empty numeric vector.")
    return(NULL)
  }
  return(mean(values, na.rm = TRUE))
}

calculate_average(c(80, 90, 100))
calculate_average(numeric(0))

