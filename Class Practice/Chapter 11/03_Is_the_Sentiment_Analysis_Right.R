# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 11 (Sections 11.5-11.6) · Judge: Is the Sentiment Analysis Right?
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter.
#  - First we take ONE review through the book's analysis, one step at
#    a time. Then you run the same analysis on all 100 reviews.
#  - Long code you have seen before, and the AI's code from §11.6, is
#    already typed for you. Judging it is the lesson.
#  - PREDICT: write your guess on the blank BEFORE you run the code.
#  - TODO: write the code in the space under the comment.
#  - QUESTION: answer as a comment, in your own words.
#
#
# Name: ______________________   Date: ______________
# =====================================================================

# ---- Setup -----------------------------------------------------------
library(stringr)
library(dplyr)
library(ggplot2)

# The book's 100 IMDB reviews (§11.5.1). No internet? Use the second
# line with the local CSV from Book Code/.
raw <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2011/IMDB_Review_First100.csv")
# raw <- read.csv("IMDB_Review_First100.csv")

# QUESTION 0.1  Check the columns and dimensions with names(raw) and
# table(raw$sentiment). What columns are in the file, and how many
# positive vs. negative reviews are there?
#
names(raw)


# =====================================================================
# PART 1 · LABEL THREE REVIEWS BY HAND
# =====================================================================
# Already typed for you. Read all three.
raw$review[64]
raw$review[15]
raw$review[47]

# PREDICT 1.1  Thumbs up or down?
#   Review 64  ______      Review 15  ______      Review 47  ______


# =====================================================================
# PART 2 · ONE REVIEW, ONE STEP AT A TIME  (§11.5.2–11.5.3)
# =====================================================================
# Watch first, then type along. We follow review 10 through every step
# of the book's analysis and look at it after each one.
one <- raw$review[10]
one

# PREDICT 2.1  Thumbs up or down for review 10?   ______

# Already typed for you: the book's two word lists (§11.5.3).
positive_words <- c("good", "great", "excellent", "awesome", "amazing")
negative_words <- c("bad", "terrible", "awful", "horrible", "disappointing")

# str_c(..., collapse = "|") glues the words into ONE pattern,
# "good|great|excellent|awesome|amazing", which means "any of these".
str_c(positive_words, collapse = "|")

# TODO 2.2  Before any cleaning: does the raw review contain a positive
# word? str_detect(one, str_c(positive_words, collapse = "|"))




# QUESTION 2.3  The review ends with "Great Camp!!!". Why FALSE?
#

# TODO 2.4  Step 1: lowercase. Make step1 with str_to_lower(one), print
# it, then run the same str_detect() on step1.




# TODO 2.5  Step 2: remove punctuation. Make step2 with
# str_replace_all(step1, "[[:punct:]]", "") and print it.




# QUESTION 2.6  The periods, the comma and the "!!!" are gone. What is
# still there that is not a word?
#

# TODO 2.7  Step 3: trim the ends. Make step3 with str_trim(step2).
# Compare nchar(step2) and nchar(step3).




# TODO 2.8  Which list words are in the cleaned review? Use
# str_extract_all(step3, str_c(c(positive_words, negative_words),
#                              collapse = "|"))




# QUESTION 2.9  The review also says "love" and "liked". Why don't they
# count? What label would it get without the last two words?
#

# Already typed for you: the book's labelling rule (§11.5.3), run on
# our one cleaned review. case_when() checks the lines from the top and
# stops at the FIRST one that is TRUE.
tibble(review = step3) |>
  mutate(sentiment_word = case_when(
    str_detect(review, str_c(positive_words, collapse = "|")) ~ "Positive",
    str_detect(review, str_c(negative_words, collapse = "|")) ~ "Negative",
    TRUE ~ "Neutral"
  ))

# That is the whole analysis: lowercase, remove punctuation, trim, then
# look for list words. Now you do it for all 100 reviews at once.


# =====================================================================
# PART 3 · YOUR TURN: ALL 100 REVIEWS  (§11.5.2–11.5.4)
# =====================================================================
# TODO 3.1  Do steps 1–3 on the whole review column. Make imdb_reviews
# from raw with ONE mutate() that does the three steps, in order:
#   review = str_to_lower(review),
#   review = str_replace_all(review, "[[:punct:]]", ""),
#   review = str_trim(review)




# TODO 3.2  Copy the case_when() from Part 2 into a mutate() on
# imdb_reviews, so every review gets a sentiment_word.




# TODO 3.3  Check your work: row 10 should match Part 2. Print
# imdb_reviews$review[10] == step3 and imdb_reviews$sentiment_word[10].




# TODO 3.4  Count the labels with table(), then draw the book's bar
# plot: ggplot(imdb_reviews, aes(x = sentiment_word)) + geom_bar()




# TODO 3.5  What did the code say about OUR three reviews from Part 1?
# Print imdb_reviews$sentiment_word[c(64, 15, 47)].




# QUESTION 3.6  Why did it miss 64 and 47?
#


# =====================================================================
# PART 4 · SWAP TWO LINES
# =====================================================================
# Already typed for you: TRUE/FALSE for each review, for each list.
has_pos <- str_detect(imdb_reviews$review, str_c(positive_words, collapse = "|"))
has_neg <- str_detect(imdb_reviews$review, str_c(negative_words, collapse = "|"))

# TODO 4.1  How many reviews contain words from BOTH lists? Try
# table(has_pos, has_neg), or sum(has_pos & has_neg).




# QUESTION 4.2  case_when() stops at the FIRST condition that is TRUE.
# What label do those 24 reviews get?
#

# PREDICT 4.3  Swap the order: check NEGATIVE first. New counts?
#   Negative ______   Neutral ______   Positive ______

# TODO 4.4  Make a new column, swapped, with the same case_when() but
# the negative line first. Then table() it.




# QUESTION 4.5  Same reviews, same words, same functions. "Mostly
# positive" or not? Who decided?
#

# The rule: when a rule has to break a tie, the tie-break is a
# decision. It belongs in the report, because here it decides the
# headline.


# =====================================================================
# PART 5 · CHECK IT AGAINST THE REVIEWERS' OWN SCORES
# =====================================================================
# No Sentiment column, so we use the 13 reviews with a score that last
# Wednesday's regex exercise found.
# Already typed for you: pull out each review's score.
# (str_match() is like str_extract(), but also hands back the part in
# the first ( ), which here is just the number.)
score_rx <- "\\b(\\d+(\\.\\d+)?)\\s?(/|out of)\\s?10\\b"
imdb_reviews$score <- as.numeric(str_match(raw$review, score_rx)[, 2])

# Already typed for you: keep the scored reviews, drop review 62 (the
# site's average, not the reviewer's score), and call 7+ positive and
# 4 or less negative.
check <- imdb_reviews |>
  mutate(id = row_number()) |>
  filter(!is.na(score), id != 62) |>
  mutate(truth = ifelse(score >= 7, "Positive", "Negative")) |>
  select(id, score, truth, sentiment_word, swapped)
check

# PREDICT 5.1  Out of 12, how many does the book's sentiment_word get
# right?   ______

# TODO 5.2  Count the matches: sum(check$sentiment_word == check$truth).
# Do the same for swapped.




# TODO 5.3  Review 84 (score 3/10) is called Positive. Which list words
# does it use? Same tool as TODO 2.8:
# str_extract_all(imdb_reviews$review[84],
#                 str_c(c(positive_words, negative_words), collapse = "|"))




# QUESTION 5.4  10 of these 12 scores are negative. Can you say "the
# book's method is right 33% of the time on IMDB reviews"? (Chapter 9.)
#

# The rule: a classifier with nothing to check it against only
# describes its own rule. The bar chart shows what the word lists did,
# not how the reviewers felt.


# =====================================================================
# PART 6 · AI SECTION: IT IMPROVED THE CODE AND CHANGED THE MODEL (§11.6)
# =====================================================================
# Already typed for you: Copilot's code from §11.6, as printed in the
# book (it uses %>%, the older pipe; same idea as |>).
positive_words_ai <- c("amazing", "awesome", "delightful", "excellent",
                       "fantastic", "good", "happy", "inspiring",
                       "joyful", "optimistic", "remarkable", "wonderful")
negative_words_ai <- c("awful", "bad", "depressing", "disappointing",
                       "frustrating", "horrible", "miserable", "poor",
                       "sad", "terrible", "unhappy", "woeful")
positive_pattern <- paste0("\\b(", paste(positive_words_ai, collapse = "|"), ")\\b")
negative_pattern <- paste0("\\b(", paste(negative_words_ai, collapse = "|"), ")\\b")

imdb_reviews_results <- imdb_reviews %>%
  mutate(
    clean_review = review %>%
      str_remove_all("<[^>]+>") %>%
      str_to_lower() %>%
      str_remove_all("[[:punct:]]") %>%
      str_squish(),
    positive_present = str_detect(clean_review, positive_pattern),
    negative_present = str_detect(clean_review, negative_pattern),
    sentiment = case_when(
      positive_present & !negative_present ~ "positive",
      negative_present & !positive_present ~ "negative",
      positive_present & negative_present  ~ "mixed",
      TRUE ~ "neutral"
    )
  )

# PREDICT 6.1  The book says the AI's code is "similar to the one we
# wrote". About how many positives will it find?   ______

# TODO 6.2  table() the AI's sentiment column. Then put the two side by
# side: table(book = imdb_reviews$sentiment_word,
#             ai   = imdb_reviews_results$sentiment)




# QUESTION 6.3  Name two things the AI's version does BETTER.
#

# TODO 6.4  Our review 10 again. What does the AI's version call it?
# Print imdb_reviews_results$sentiment[10]. Then check whether "great"
# is on the AI's list: "great" %in% positive_words_ai




# QUESTION 6.5  Why is "similar" the wrong word for the AI's code?
#

# The rule: when an AI rewrites an analysis, compare the new output
# with the old one. In this code the word lists are the model.


# =====================================================================
# PART 7 · CHECK AGAINST THE GROUND-TRUTH LABELS
# =====================================================================
# IMDB_Review_First100.csv includes the ground-truth `sentiment` column
# ("positive" / "negative") for all 100 reviews.
#
# TODO 7.1  Build a confusion table comparing raw$sentiment against
# the book's classification (imdb_reviews$sentiment_word) and against
# the AI's classification (imdb_reviews_results$sentiment).




# TODO 7.2  Compute the accuracy of each method on the reviews where it
# made a decisive positive/negative call. Which method performed better,
# and what kind of review fools simple keyword lists?




# =====================================================================
# QUICK REFERENCE
# =====================================================================
# str_to_lower(x)                           "Great" -> "great"
# str_replace_all(x, "[[:punct:]]", "")     drop punctuation
# str_trim(x)                               drop spaces at the ends
# str_c(words, collapse = "|")              "good|great|..." (one pattern)
# str_extract_all(x, pattern)               which words matched
# case_when(a ~ "x", b ~ "y", TRUE ~ "z")   first TRUE wins; order matters
# "\\b(good|great)\\b"                      whole words only
# str_remove_all(x, "<[^>]+>")              drop HTML tags
# "[[:punct:]]" in stringr                  keeps < > $ + = ^ | ~
# str_match(x, p)[, 2]                      the part in the first ( )
# sum(predicted == truth)                   how many a rule got right
# =====================================================================
