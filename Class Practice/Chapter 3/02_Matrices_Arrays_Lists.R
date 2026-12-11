# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 3 (Sections 3.3-3.5) · Matrices, Arrays, and Lists
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
#  HOW TO USE THIS FILE
#    - Type your code on the blank lines under each TODO, as we go.
#    - Data that is long to type is already here. Just run those lines.
#    - PREDICT lines: write your guess in the comment BEFORE you run anything.
# ==============================================================================

# Your name:
# Date:



# ------------------------------------------------------------------------------
# WARM-UP — no notes, no scrolling back
# ------------------------------------------------------------------------------

# Write your answer in the blank, THEN run the line to check.
#
#   as.numeric(factor(c("10", "20", "30")))   ->  ____________________
#   class(c(1, "a", TRUE))                    ->  ____________________





# ------------------------------------------------------------------------------
# PART 1 — CREATING MATRICES                                           (3.3.1)
# ------------------------------------------------------------------------------

# PREDICT FIRST. Do not run yet. Fill in the grid you expect from
#
#     matrix(1:6, nrow = 2)
#
#        [,1] [,2] [,3]
#   [1,]  ___  ___  ___
#   [2,]  ___  ___  ___

# TODO 1.1  Now run it.



# TODO 1.2  Run the same call with  byrow = TRUE  added.
#           Which one matched your prediction?



# R fills a matrix by COLUMN unless you tell it otherwise. Almost everyone
# reads it the other way the first time.

# TODO 1.3  Store the byrow = FALSE version as  m  and print it.



# TODO 1.4  Pull out the value in row 1, column 2 using  m[row, col]



# This bracket grammar — [row, column] — is exactly what data frames use on
# Friday. Learn it here where the object is small.



# ------------------------------------------------------------------------------
# PART 2 — MATRIX ARITHMETIC                                           (3.3.3)
# ------------------------------------------------------------------------------

# Already typed for you. Run these two lines.
matrix_1 <- matrix(1:9, nrow = 3, ncol = 3)
matrix_2 <- matrix(9:1, nrow = 3, ncol = 3)

# TODO 2.1  Add the two matrices.



# TODO 2.2  Multiply them with  *  and then with  %*%
#           Run both. They are NOT the same operation.
#             *    multiplies matching cells (elementwise)
#             %*%  is real matrix multiplication (rows times columns)





# TODO 2.3  Transpose matrix_1 with t().



# ------------------------------------------------------------------------------
# PART 3 — ARRAYS                                                        (3.4)
# ------------------------------------------------------------------------------

# TODO 3.1  Build a 3 x 2 x 2 array from the numbers 1 to 12.
#           Use  array(1:12, dim = c(3, 2, 2))  and store it as  arr



# TODO 3.2  Print it. How many layers did you get, and what shape is each one?



# TODO 3.3  Pull out row 3, column 2, layer 2 using  arr[i, j, k]



# WHY THIS MATTERS: a colour photograph IS an array.
# A 256 x 256 RGB image is a 256 x 256 x 3 array — height, width, and one
# layer each for red, green and blue. image_array[100, 150, 1] is the amount
# of red in a single pixel. Every filter on your phone is arithmetic on this.



# ------------------------------------------------------------------------------
# PART 4 — LISTS                                                         (3.5)
# ------------------------------------------------------------------------------

# Already typed for you. This one is long, and typing it is not the lesson.
# Run it, then look at what came back.
list_of_data <- list(
  numeric_vector   = c(1, 2, 3, 4, 5),
  character_vector = c("apple", "banana", "cherry", "date", "elderberry"),
  logical_vector   = c(TRUE, FALSE, TRUE, FALSE, TRUE),
  matrix_data      = matrix(1:9, nrow = 3, ncol = 3),
  array_data       = array(1:12, dim = c(3, 2, 2))
)

print(list_of_data)

# A vector holds ONE type. A list holds anything, including other lists.
# That is the whole reason lists exist.

# TODO 4.1  Pull out the numeric vector using the  $  operator.



# TODO 4.2  Pull out the matrix using double brackets and its NAME:
#           list_of_data[["matrix_data"]]



# TODO 4.3  Pull out the FIRST element using double brackets and its POSITION.



# TODO 4.4  Now chain. Get the first element of the character vector
#           that lives inside the list.



# TODO 4.5  Chain again. Get row 2, column 3 of the matrix inside the list.



# TODO 4.6  Add a new element to the list called  new_element  holding
#           c(6, 7, 8, 9, 10). Use  $  . Then print names(list_of_data).





# ------------------------------------------------------------------------------
# PART 5 — THE BRIDGE TO FRIDAY                          (do not skip this)
# ------------------------------------------------------------------------------

# Already typed for you. Run it.
df <- data.frame(
  name    = c("Alice", "Bob", "Charlie", "David", "Eve"),
  age     = c(25, 30, 35, 40, 45),
  height  = c(5.6, 5.8, 5.9, 6.0, 6.2),
  married = c(TRUE, FALSE, TRUE, TRUE, FALSE)
)

# TODO 5.1  Run these two lines and think about what they tell you.
#           is.list(df)
#           length(df)





# TODO 5.2  length(df) gave you 4, not 5. Write in a comment what the 4 counts.
#
#

# A DATA FRAME IS A LIST OF EQUAL-LENGTH VECTORS.
# Friday starts from that sentence, so do not lose this file.



# ==============================================================================
#  BEFORE YOU LEAVE
#    - Save this file.
#    - Friday: data frames, then Lab 3. Bring this script.
# ==============================================================================
