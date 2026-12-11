# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 8 (for Loops) · Seven Tries: for Loops
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# WHAT TO DO
#  1. PLAY IT. Click Source at the top right of this pane (or press
#     Ctrl/Cmd + Shift + S).
#     The game starts in the Console: type your guesses there
#     and press Enter. Play at least twice.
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

# ???
seven_tries <- function() {

  # ???
  secret <- sample(1:100, 1)

  # ???
  cat("I'm thinking of a number from 1 to 100.\n")
  cat("You have 7 tries. Good luck!\n")

  # ???
  for (turn in 1:7) {

    # ???
    guess <- as.numeric(readline(paste0("Try ", turn, " of 7: ")))

    # ???
    if (guess == secret) {
      cat("Got it in", turn, "tries!\n")
      break
      # ???
    } else if (guess < secret) {
      cat("Too low.\n")
    } else {
      cat("Too high.\n")
    }
  }

  # ???
  if (guess != secret) {
    cat("Out of tries! The number was", secret, "\n")
  }
}

# ???
seven_tries()

# ---------------------------------------------------------------------
# QUESTIONS  (answer as comments under each one)
# ---------------------------------------------------------------------
# Q1. Make the game give 10 tries instead of 7. Which lines did you
#     have to change? How could you write the game so only ONE line
#     would need to change?
#
# Q2. Delete the word break, Source the file again, and win early.
#     What happens, and why? (Put break back when you are done.)
#
# Q3. Type the word fifty as a guess. What does R say, and which line
#     causes it?
#
# ---------------------------------------------------------------------
# EXTRA FEATURE: add ONE of these, or invent your own.
# Mark every line you add or change with  # NEW
# ---------------------------------------------------------------------
#  [*]    After each wrong guess, say how many tries are left.
#  [*]    Let the player choose the top of the range (50, 100, 1000)
#         at the start of the game.
#  [**]   Say "Warm!" when a wrong guess is within 10 of the secret.
#  [**]   At the end, ask "Play again? (y/n)" and start a new game on y.
#  [***]  Play several games and report the player's best score.
#  [***]  Stop a typo like "fifty" from crashing the game. (Hint:
#         is.na() and next. Decide whether a typo should cost a try.)
# ---------------------------------------------------------------------
