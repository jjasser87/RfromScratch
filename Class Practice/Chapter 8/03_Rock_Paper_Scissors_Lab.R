# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 8 (for + while Lab) · Rock, Paper, Scissors: Both Loops Together
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# WHAT TO DO
#  1. PLAY IT. Click Source at the top right of this pane (or press
#     Ctrl/Cmd + Shift + S).
#     A best-of-5 match starts in the Console: type rock, paper, or
#     scissors each round. Play at least two matches.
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
moves <- c("rock", "paper", "scissors")

# ???
beats <- c(rock = "scissors", paper = "rock", scissors = "paper")

# ???
judge <- function(me, cpu) {
  # ???
  if (me == cpu) {
    return("tie")
  # ???
  } else if (beats[me] == cpu) {
    return("win")
  # ???
  } else {
    return("lose")
  }
}

# ???
play_rps <- function() {

  # ???
  wins <- 0
  losses <- 0
  ties <- 0

  cat("Rock, Paper, Scissors: best of 5 against the computer.\n")

  # ???
  for (round in 1:5) {

    # ???
    me <- tolower(readline(paste0("Round ", round,
                                  ": rock, paper, or scissors? ")))

    # ???
    while (!(me %in% moves)) {
      me <- tolower(readline("Please type rock, paper, or scissors: "))
    }

    # ???
    cpu <- sample(moves, 1)

    # ???
    result <- judge(me, cpu)

    # ???
    cat("Computer chose", cpu, "-", switch(result,
                                           win  = "you win this round.",
                                           lose = "computer wins this round.",
                                           tie  = "it's a tie."), "\n")

    # ???
    if (result == "win") {
      wins <- wins + 1
    } else if (result == "lose") {
      losses <- losses + 1
    } else {
      ties <- ties + 1
    }
  }

  # ???
  cat("\nFinal score: you", wins, "- computer", losses, "- ties", ties, "\n")
  if (wins > losses) {
    cat("You win the match!\n")
  } else if (losses > wins) {
    cat("The computer wins the match.\n")
  } else {
    cat("The match is a draw.\n")
  }
}

# ???
play_rps()

# ---------------------------------------------------------------------
# QUESTIONS  (answer as comments under each one)
# ---------------------------------------------------------------------
# Q1. In the Console, run judge("Rock", "paper"). What happens, and why?
#     Which line in play_rps() stops this from happening in the game?
#
# Q2. play_rps() has two loops, one inside the other. Which one is a
#     for loop and which is a while loop? Why does each fit its job?
#
# Q3. Move  wins <- 0  to the first line INSIDE the for loop, play a
#     match, and look at the final score. What went wrong? (Put it
#     back afterwards.)
#
# ---------------------------------------------------------------------
# EXTRA FEATURE: add ONE of these, or invent your own.
# Mark every line you add or change with  # NEW
# ---------------------------------------------------------------------
#  [*]    Print the running score after every round.
#  [*]    Let the player choose how many rounds to play.
#  [**]   Let the player type q to quit the match early (use break).
#  [**]   Change the match to "first to 3 wins". (Which loop would you
#         use, and why?)
#  [***]  Make the computer smarter: instead of picking at random, it
#         plays whatever beats the player's PREVIOUS move.
#  [***]  Add lizard and spock (each move now beats two others, so
#         beats needs to hold two values per move).
# ---------------------------------------------------------------------
