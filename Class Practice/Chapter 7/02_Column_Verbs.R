# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 7 (Section 7.6) · Column Verbs (select, rename, mutate)
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#   Same as Monday: TODO = you type, PREDICT = guess first, then run.
#
#   Name: ______________________    Date: ______________
# =====================================================================

library(dplyr)
df <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%205/RPG.csv")
# (Offline fallback: df <- read.csv("RPG.csv"))


# ---------------------------------------------------------------------
# 1. select() - keep the COLUMNS you name   (§7.6.1)
# ---------------------------------------------------------------------
# Monday: filter() picks rows.  Today: select() picks columns.

# TODO 1.1  Keep only Level, FBoss and Class, and then head().


# TODO 1.2  Keep everything EXCEPT Class and FBoss - put a minus sign
#           in front of each. Then names() to see what is left.


# TODO 1.3  A colon selects a RANGE of neighbouring columns.
#           Select Class, then Armor:Magic. Then head().


# TODO 1.4  Misspell a column on purpose: select(Level, Lvl)
#           Read the error - it names the column it could not find.


# TODO 1.5  select() can rename while it picks: new = old.
#           Select Level, Boss = FBoss, and Class. Then head().



# ---------------------------------------------------------------------
# 2. rename() - and the difference between SHOWING and SAVING (§7.6.2)
# ---------------------------------------------------------------------

# TODO 2.1  Rename FBoss to FinalBoss (new name = old name), then head().


# TODO 2.2  Now check: names(df)
# PREDICT (FBoss or FinalBoss?): ________


# Nothing changed. Same as Monday - to KEEP it, assign it back.
# TODO 2.3  Make it permanent: df <- df |> rename(FinalBoss = FBoss)
#           then run names(df) again.


# TODO 2.4  Run the exact line from 2.3 a SECOND time.
# PREDICT: ________
# The column FBoss no longer exists, so there is nothing to rename.
# If you ever hit this error, the fix is to re-run the read.csv() line
# at the top so df starts fresh.

# The rest of this file (and the book) uses FinalBoss from here on.


# ---------------------------------------------------------------------
# 3. mutate() - make a NEW column out of old ones   (§7.6.3)
# ---------------------------------------------------------------------

# TODO 3.1  Add a column AvgAttr = the average of the four attributes
#           (Armor + Weapon + Physical + Magic) / 4. Then head().


# TODO 3.2  In the SAME mutate(), after AvgAttr, add
#           ChrStr = ifelse(AvgAttr >= 50, "Strong", "Weak")
#           (last week's ifelse, now inside a verb).
#           Save the result as rpg2. Then table(rpg2$ChrStr).
# PREDICT (roughly how many Strong?): ________


# TODO 3.3  Order matters inside mutate(). This one is already typed
#           with the two columns in the WRONG order. Delete the # at
#           the start of BOTH lines, run them, and read the error:
# df |> mutate(ChrStr = ifelse(AvgAttr >= 50, "Strong", "Weak"),
#              AvgAttr = (Armor + Weapon + Physical + Magic) / 4)
# mutate() builds columns top to bottom. You cannot use a column
# before the line that creates it.


# ---------------------------------------------------------------------
# 4. PREDICT FIRST - three things mutate() does that surprise people
# ---------------------------------------------------------------------
# Write each prediction BEFORE running.

# (a) Give a new column the SAME name as an old one:
a <- df |> mutate(Level = Level + 10)
# PREDICT - how many columns does a have, and what is a$Level[1]?
#           (df$Level[1] is 77)  ________
# TODO 4.1  Check with ncol(a) and a$Level[1].


# (b) Give a new column ONE value instead of a calculation:
b <- df |> mutate(Game = "RPG")
# PREDICT - how many rows say "RPG"? ________
# TODO 4.2  Check with table(b$Game).


# (c) Give a new column TWO values. Delete the # and run:
# df |> mutate(Bonus = c(5, 10))
# PREDICT (works or error?): ________

# The rules: an existing name is REPLACED, with no warning - Level is
# gone and you never asked. One value is copied to every row. Anything
# else must be exactly one value per row, or dplyr refuses.


# ---------------------------------------------------------------------
# 5. Rows AND columns in one pipeline
# ---------------------------------------------------------------------

# TODO 5.1  Your own pipeline, one verb per line:
#           keep characters at Level 90 or higher, and then
#           keep only Class, Level and Magic, and then
#           sort by Magic, highest first, and then head(3).
#           Which class has the top Magic among Level 90+? ________


# §7.8.1 - the book asked an AI for a pipeline. Already typed, exactly
# as the book's AI wrote it. Note it uses %>% - an older pipe from the
# magrittr package. For everything we do, %>% and |> behave the same.
df_filtered <- df %>%
  filter(Level > 80) %>%
  mutate(StatsSum = Armor + Weapon + Physical + Magic) %>%
  arrange(desc(StatsSum))

# The book never shows what this produced. Check it yourself.
# TODO 5.2  How many rows does df_filtered have? Then check that number
#           a DIFFERENT way, without dplyr: sum(df$Level > 80)


# TODO 5.3  Look at the top row: head(df_filtered, 1)
#           Which class has the highest StatsSum above Level 80? ________
#
# Notice what the book's prompt included: the output of str(df). Give
# a model the STRUCTURE of your data, not just a description of it.


# ---------------------------------------------------------------------
# 6. CLOSE - which class is strongest?
# ---------------------------------------------------------------------
# rpg2 has an AvgAttr for every character. Which CLASS has the highest
# average AvgAttr? Today that is six filters and six means.
# PREDICT (which class?): ________
# Friday: group_by() answers it in one line - and the answer is not
# what most people expect.

# ---------------------------------------------------------------------
# QUICK REFERENCE - today
#   select(a, b) / select(-a) / select(a:d)     keep / drop / range
#   select(new = old)                           pick and rename
#   rename(new = old)                           rename a column
#   mutate(new = ...)                           add a column (same rows)
#   mutate(old = ...)                           REPLACES the old column
#   df <- df |> ...                             KEEP the change
# =====================================================================
