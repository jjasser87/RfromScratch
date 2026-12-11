# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 8 (while Loops) · Guess Forever and Mind Reader: while Loops
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# WHAT TO DO
#  1. PLAY IT. Click Source at the top right of this pane (or press
#     Ctrl/Cmd + Shift + S).
#     Two games run back to back in the Console. First you guess
#     the computer's number; then think of a number and answer the
#     computer's questions with h, l, or c. Play each at least twice.
#     Stuck in a game? Click in the Console and press Esc.
#  2. EXPLAIN IT. Every line that says  # ???  is yours. Replace it
#     with a comment, in your own words, saying what the code right
#     under it does and why it is there. "Loops 7 times" is not
#     enough; say what happens on each pass.
#  3. IMPROVE IT. Add ONE extra feature. Ideas are at the bottom of
#     this file, or invent your own. Mark each line you add or change
#     with  # NEW  so I can find it.
#  4. Answer the questions at the bottom as comments.
#
#
# Name: ______________________   Date: ______________
# =====================================================================

# ---------------------------------------------------------------------
# PART A: GUESS FOREVER. Monday's game with no limit on tries.
# ---------------------------------------------------------------------

# we declare a function called guess_forever
# this is our game
guess_forever <- function() {

  # we declare a variable called secret
  # this variable takes a random number every time
  # the number is in the range of 1 to 100
  secret <- sample(1:100, 1)

  # we declare a variable called guess
  # this variable will contain the number entered by the user
  # it is initialized to -1 because -1 it outside the range of 1 to 100
  guess <- -1

  # we declare a variable called tries which will count the number of tries
  # the user takes to guess the secret
  tries <- 0

  cat("Your turn: guess my number from 1 to 100. No limit!\n")

  # We initiate the while loop
  # the while loop will keep iterating until the user guesses the secret
  while (guess != secret) {

    # We are asking the user to provide a new numeric that will be stored
    # in the variable guess
    # the readline() function will ask the user for the value
    # the as.numeric() function will convert the input in a numeric value
    # we are adding 1 to the tries
    guess <- as.numeric(readline("Your guess: "))
    tries <- tries + 1

    # An if else block that checks of the guess is less than the secret
    # then it will inform the user that its too low
    # if the guess is greater than the secret, then it will inform the user
    # its too high
    if (guess < secret) {
      cat("Too low.\n")
    } else if (guess > secret) {
      cat("Too high.\n")
    }
  }

  # ???
  cat("Got it! It took you", tries, "tries.\n\n")
}

# ---------------------------------------------------------------------
# PART B: MIND READER. Now the computer guesses YOUR number.
# ---------------------------------------------------------------------

# ???
mind_reader <- function() {

  # ???
  low <- 1
  high <- 100

  # ???
  tries <- 0

  # ???
  answer <- ""

  cat("Think of a number from 1 to 100. I will read your mind.\n")

  # ???
  while (answer != "c") {

    # ???
    if (low > high) {
      cat("Wait... that's impossible. You changed your number!\n")
      break
    }

    # ???
    guess <- floor((low + high) / 2)

    # ???
    answer <- readline(paste0("Is it ", guess,
                              "? (h = higher, l = lower, c = correct): "))

    # ???
    if (!(answer %in% c("h", "l", "c"))) {
      cat("Please type h, l, or c.\n")
      next
    }

    # ???
    tries <- tries + 1

    # ???
    if (answer == "h") {
      low <- guess + 1
    } else if (answer == "l") {
      high <- guess - 1
    }
  }

  # ???
  if (answer == "c") {
    cat("I read your mind in", tries, "tries!\n")
  }
}

# ???
guess_forever()
mind_reader()

# ---------------------------------------------------------------------
# QUESTIONS  (answer as comments under each one)
# ---------------------------------------------------------------------
# Q1. In guess_forever(), why does guess start at -1? Change it to NA,
#     Source the file, and report what happens.
#
# Q2. In mind_reader(), answer yes instead of h, l or c. What does next
#     do here, and why does tries not go up?
#
# Q3. Try to cheat: keep answering h even after you pass your number.
#     What happens, and which lines catch you?
#
# Q4. Mind reader never needs more than 7 guesses for 1 to 100. Why
#     would a for loop with 1:7 still be the wrong choice here?
#
# ---------------------------------------------------------------------
# EXTRA FEATURE: add ONE of these (to either game), or invent your own.
# Mark every line you add or change with  # NEW
# ---------------------------------------------------------------------
#  [*]    Mind reader: show the range each turn ("Somewhere in 51-100").
#  [**]   Guess forever: let the player type q to give up (use break),
#         and reveal the secret when they do. Check for q BEFORE
#         as.numeric(), or "q" turns into NA.
#  [**]   Mind reader: let the player choose the top of the range
#         (100, 1000, 1000000) and see how many guesses it needs.
#  [**]   Guess forever: keep a vector of every guess and print the
#         whole list at the end.
#  [***]  Mind reader: guess a RANDOM number in the range instead of
#         the middle (sample(low:high, 1)). Does it need more tries?
#         Careful: test what sample(5:5, 1) gives you.
#  [***]  Ask "Play again? (y/n)" and keep going until the player says n.
# ---------------------------------------------------------------------
