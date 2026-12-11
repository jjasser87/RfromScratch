# R From Scratch: An Intro to Data Analytics
# Chapter 11: String Manipulation

# Basic String Manipulation Functions ----

# Create a string
text <- "Hello, World!"

# Count the number of characters in the string
nchar(text)

# Extract a substring from character position 8 through position 12 (inclusive)
# Note: the 2nd and 3rd arguments are start and stop POSITIONS, not length.
substr(text, start = 8, stop = 12)

# Create two strings
text1 <- "Hello"
text2 <- "World"

# Concatenate the two strings
paste(text1, text2)

# Note: paste() turns NA into the literal text "NA"; str_c() preserves NA
paste("Dr.", NA)

# Convert the string to uppercase and lowercase
toupper(text)
tolower(text)

# Create a string with leading and trailing whitespace
text <- "   Hello, World!   "

# Remove leading and trailing whitespace
trimws(text)

# Advanced String Manipulation Functions (stringr) ----

# Load the stringr package
library(stringr)

# Reset text to the original string
text <- "Hello, World!"

# Count the number of characters in the string
str_length(text)

# Extract a substring from position 8 through position 12 (inclusive)
str_sub(text, start = 8, end = 12)

# Concatenate strings with str_c() (preserves NA rather than printing "NA")
str_c(text1, text2)
str_c(text1, text2, sep = " ")
str_c("Dr.", NA)

# Convert to uppercase and lowercase
str_to_upper(text)
str_to_lower(text)

# Leading/trailing vs. internal whitespace: str_trim() vs. str_squish()
messy_text <- "   Hello,    World!   "
str_trim(messy_text)    # Removes outer spaces only
str_squish(messy_text)  # Removes outer spaces AND collapses repeated inner spaces

# Reset text
text <- "Hello, World!"

# Replace the substring "World" with "Universe"
str_replace(text, "World", "Universe")

# Check if the string contains the pattern "World"
str_detect(text, "World")

# Count the number of occurrences of the pattern "o"
str_count(text, "o")

# Locate the start and end positions of the first match of "World"
str_locate(text, "World")

# Extract the first match vs. all matches
str_extract(text, "o")
str_extract_all(text, "o")

# Understanding Regular Expressions ----

# Sample text
text <- c("R from Scratch is a book that introduces you to Data Analytics.",
          "The book is written by Dr. JJ")

# Find strings containing a word that starts with 'S' or 's'
# Use the word boundary \\b so we match the start of a word (not "sc" inside "disco")
matches <- grep("\\b[Ss]", text, value = TRUE)
print(matches)

# grepl() returns a logical vector (TRUE/FALSE) instead of indices or values
grepl("\\b[Ss]", text)

# Replace "Scratch" with "Scraps"
replaced_text <- str_replace(text, "Scratch", "Scraps")
print(replaced_text)

# The IMDB Review Dataset: A Simple Sentiment Analysis ----

# Load the IMDB review dataset (100 reviews with ground-truth `sentiment` labels)
imdb_reviews <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%2011/IMDB_Review_First100.csv")
str(imdb_reviews)

# Load dplyr and ggplot2
library(dplyr)
library(ggplot2)

## Step-by-Step Check on a Single Review (Review 10) ----
# Walking one short review through the pipeline first makes every cleaning step visible
r10 <- imdb_reviews$review[10]
r10

positive_words <- c("good", "great", "excellent", "awesome", "amazing")
negative_words <- c("bad", "terrible", "awful", "horrible", "disappointing")
pos_pattern <- str_c("\\b(", str_c(positive_words, collapse = "|"), ")\\b")
neg_pattern <- str_c("\\b(", str_c(negative_words, collapse = "|"), ")\\b")

# Before lowercasing, "Great" does not match "great"
str_detect(r10, pos_pattern)
# After cleaning and lowercasing, it matches
r10_clean <- r10 |>
  str_remove_all("<[^>]+>") |>
  str_to_lower() |>
  str_replace_all("[[:punct:]]", " ") |>
  str_squish()
str_extract_all(r10_clean, pos_pattern)

## Clean and Classify All 100 Reviews ----
# Note: strip HTML tags (<br />) BEFORE punctuation removal, because ICU
# classifies '<' and '>' as symbols rather than punctuation.
imdb_reviews <- imdb_reviews |>
  mutate(
    review_clean = review |>
      str_remove_all("<[^>]+>") |>
      str_to_lower() |>
      str_replace_all("[[:punct:]]", " ") |>
      str_squish(),
    has_pos = str_detect(review_clean, pos_pattern),
    has_neg = str_detect(review_clean, neg_pattern),
    # Include a "Mixed" branch so reviews with BOTH positive and negative words
    # are not silently decided by whichever case_when() branch comes first.
    predicted_sentiment = case_when(
      has_pos & has_neg ~ "Mixed",
      has_pos           ~ "Positive",
      has_neg           ~ "Negative",
      TRUE              ~ "Neutral"
    )
  )

# Inspect predicted sentiment counts
imdb_reviews |>
  count(predicted_sentiment)

## Evaluate Against the Ground-Truth Sentiment Labels ----
# Compare our simple keyword classifier against the actual IMDB labels
confusion <- table(
  Actual    = imdb_reviews$sentiment,
  Predicted = imdb_reviews$predicted_sentiment
)
print(confusion)

# Accuracy across all 100 reviews (treating Mixed/Neutral as non-matches)
overall_acc <- mean(tolower(imdb_reviews$predicted_sentiment) == imdb_reviews$sentiment)
cat(sprintf("Overall accuracy (all 100 reviews): %.1f%%\n", 100 * overall_acc))

# Accuracy among reviews where the rule made a clear Positive/Negative call
decisive <- imdb_reviews |>
  filter(predicted_sentiment %in% c("Positive", "Negative"))
decisive_acc <- mean(tolower(decisive$predicted_sentiment) == decisive$sentiment)
cat(sprintf("Accuracy on decisive calls (%d reviews): %.1f%%\n",
            nrow(decisive), 100 * decisive_acc))

# Visualize predicted sentiment broken down by actual IMDB label
ggplot(imdb_reviews, aes(x = predicted_sentiment, fill = sentiment)) +
  geom_bar(position = "dodge") +
  labs(title = "Keyword Sentiment Rule vs. Actual IMDB Labels (n = 100)",
       x = "Predicted Sentiment",
       y = "Number of Reviews",
       fill = "Actual Label") +
  theme_minimal()
