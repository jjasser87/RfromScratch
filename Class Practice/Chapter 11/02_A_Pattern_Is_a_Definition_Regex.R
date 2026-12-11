# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 11 (Sections 11.3.6-11.4) · A Pattern Is a Definition (Regex)
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along in class. Run ONE line or block at a time with
#    Ctrl/Cmd + Enter. Do NOT click Source: one line is supposed to stop
#    with an error, and reading that error is the lesson.
#  - Every vector we experiment with is already typed for you.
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

# The book's 100 IMDB reviews (§11.5.1), read straight from GitHub.
# No internet? Use the local CSV from Book Code/Chapter 11/ with the second line.
raw <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2011/IMDB_Review_First100.csv")
# raw <- read.csv("IMDB_Review_First100.csv")
dim(raw)


# =====================================================================
# PART 1 · REPLACE, DETECT, COUNT  (§11.3.6–11.3.8)
# =====================================================================
# PREDICT 1.1
#   str_replace("data and more data", "data", "info")       ______
#   str_replace_all("data and more data", "data", "info")   ______

# TODO 1.2  Run both.




text <- "Hello, World!"

# PREDICT 1.3  str_detect(text, "world")   TRUE or FALSE?   ______
str_detect(text, "world")

# TODO 1.4  Make the search ignore case: wrap the pattern in
# regex("world", ignore_case = TRUE).




# TODO 1.5  Count the "o"s and the "l"s in text with str_count(). Then
# pull them out with str_extract_all(text, "o").




# =====================================================================
# PART 2 · A DOT IS NOT A DOT  (§11.4)
# =====================================================================
# PREDICT 2.1  How many "." in "3.14 + 2.71"?   ______
# Now predict what R says:  str_count("3.14 + 2.71", ".")   ______
str_count("3.14 + 2.71", ".")

# QUESTION 2.2  Where did 11 come from?
#

# TODO 2.3  Count real dots two ways: fixed(".") and "\\."




# PREDICT 2.4  str_replace_all("a.b.c", ".", "-")   ______
str_replace_all("a.b.c", ".", "-")

# Already typed for you. This line is SUPPOSED to stop with an error.
str_count(text, "?")

# QUESTION 2.5  The dot gave a wrong answer quietly; the ? stopped with
# an error. Which is worse, and why?
#

# The rule: in a pattern some punctuation marks are instructions
# ( . ? * + ^ $ | ( ) [ ] ). When you mean the character itself, use
# fixed() or escape it with \\ .


# =====================================================================
# PART 3 · WHICH OF THESE ARE ROLLINS ADDRESSES?
# =====================================================================
# Already typed for you.
emails <- c("ana@rollins.edu", "ben@gmail.com", "cleo@rollins.edu ",
            "dev@rollins.edu.fake.com", "eli@rollins-edu.net",
            "Fay@Rollins.edu")

# QUESTION 3.1  BEFORE any code: which of the six are real Rollins
# addresses? Write the definition in words.
#

# PREDICT and TODO 3.2  Run str_detect(emails, pattern) for each
# pattern below, in order. Before each one, write which names you
# expect to be TRUE.
#   "rollins.edu"       ______________________
#   "rollins\\.edu"     ______________________
#   "@rollins\\.edu$"   ______________________




# QUESTION 3.3  For each pattern: who got in who shouldn't have, or who
# was left out?
#

# TODO 3.4  Clean first (Monday), then use the tight pattern:
# str_detect(str_squish(str_to_lower(emails)), "@rollins\\.edu$")




# ---- ^ means "starts with" ---------------------------------------------
codes <- c("DTA 250", "DTA 375", "MAT 111", "CMS 1700", "ADTA 500")

# TODO 3.5  Which codes are DTA courses? Try "DTA", then "^DTA".




# The rule: write the definition in words first, then the pattern.
# Every loose part of the pattern lets in strings that should not match.


# =====================================================================
# PART 4 · READ THE BOOK'S PATTERN BACK IN ENGLISH  (§11.4)
# =====================================================================
# The book's comment says "Find words that start with 'S' or 's'" and
# then uses the pattern "[Ss]c".

# QUESTION 4.1  Read "[Ss]c" aloud as a sentence. ([ ] means "any one
# of these characters".)
#

# Already typed for you: words picked to tell the two readings apart.
w <- c("Scratch", "disco", "Science", "Sam", "sun", "mosaic")

# TODO 4.2  Run grep("[Ss]c", w, value = TRUE), then
# grep("^[Ss]", w, value = TRUE).




# grepl() answers TRUE/FALSE for each string, which is what filter()
# needs. Already typed for you:
tibble(word = w) |> filter(grepl("^[Ss]", word))

# The rule: read a pattern back as a sentence. If it doesn't match the
# comment above it, one of them is wrong.


# =====================================================================
# PART 5 · HOW MANY REVIEWERS GAVE A SCORE?
# =====================================================================
# Some reviewers end with a score like "3/10" or "8 out of 10".
# \\d means "a digit" and + means "one or more of the thing before".

# QUESTION 5.1  With your partner: write the definition in words. What
# counts as a reviewer's score?
#

# TODO 5.2  Count the reviews that match each attempt:
#   sum(str_detect(raw$review, "\\d+/10"))
#   sum(str_detect(raw$review, "\\d+ out of 10"))




# TODO 5.3  Loosen it: extract every "number/number" in every review.
#   unlist(str_extract_all(raw$review, "\\d+(\\.\\d+)?/\\d+"))




# QUESTION 5.4  Which matches are NOT scores?
#

# Already typed for you: one pattern for both forms, with an optional
# decimal and optional spaces. Which reviews match?
score_rx <- "\\b(\\d+(\\.\\d+)?)\\s?(/|out of)\\s?10\\b"
which(str_detect(raw$review, score_rx))

# PREDICT 5.5  Review 62 matches with "8/10". Was that reviewer happy?
# ______
str_extract(raw$review[62], ".{0,60}8/10.{0,40}")

# QUESTION 5.6  The pattern found 13 reviews. Is that 13 reviewers'
# scores?
#

# The rule: a match count is a claim. Read a sample of the matches
# before you trust the count. (Friday uses these 13.)


# =====================================================================
# PART 6 · WHAT COUNTS AS A WORD?
# =====================================================================
x <- c("badly", "badminton", "goodbye", "not good", "greatest", "Great")

# PREDICT 6.1  Which are TRUE for the pattern "bad|good|great"?
# (| means "or".)   ________________________________

# TODO 6.2  Run it. Then run it again with word edges:
# "\\b(bad|good|great)\\b"   (\\b marks the edge of a word)




# QUESTION 6.3  Word edges fixed "goodbye". Which two problems are left?
#


# =====================================================================
# THIS WEEK · PHASE 1
# =====================================================================
# If your dataset has a text column, bring ONE pattern you could use to
# make a new TRUE/FALSE column from it, e.g.
#   mutate(mentions_price = str_detect(str_to_lower(comment), "price"))
# and write the definition in words above it.


# =====================================================================
# QUICK REFERENCE
# =====================================================================
# str_detect(x, p)        TRUE/FALSE: does x contain p?
# str_count(x, p)         how many times
# str_extract(x, p)       first match;  str_extract_all(): every match
# str_replace(x, p, r)    first match only;  str_replace_all(): every one
# grep(p, x, value=TRUE)  the strings that match;  grepl(): TRUE/FALSE
# .   any character        \\.  or fixed(".")   a real dot
# ^   start of string      $   end of string
# [Ss]  one of these       |   or        ( )  group
# \\d  a digit             +   one or more of the thing before
# ?   zero or one          \\b  edge of a word
# regex("p", ignore_case = TRUE)    ignore capitals
# =====================================================================
