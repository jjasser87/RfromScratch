# R from Scratch: An Intro to Data Analytics

Companion code, datasets, and guided class practice scripts for **Dr. Jasser Jasser's** textbook *R from Scratch: An Intro to Data Analytics* (used in **DTA 250: Fundamentals of Data Science and Analytics** at Rollins College).

## Repository Layout

The repository is organized into two main folders:

1. **[`Book Code/`](Book%20Code)** — Complete, runnable textbook chapter scripts (`Chapter 1`–`Chapter 15`) and all course datasets.
2. **[`Class Practice/`](Class%20Practice)** — Student practice and lab scripts organized by chapter (`Chapter 2`–`Chapter 15`). These contain guided `PREDICT`, `TODO`, and `QUESTION` comment prompts (with long data-setup lines pre-typed) for students to complete in class or during self-study.

## Requirements

- **R >= 4.1** (for the native pipe operator `|>`)
- Packages used across chapters:
  ```r
  install.packages(c(
    "tidyverse",       # dplyr, tidyr, ggplot2, stringr, lubridate, readr
    "readxl",
    "writexl",
    "palmerpenguins",
    "zoo",
    "maps"
  ))
  # Optional (used in the Chapter 10 Star Wars join example):
  # install.packages("starwarsdb")
  ```

> **Note for R 4.5+ users:** Base R 4.5+ includes a built-in `datasets::penguins` data frame with shortened column names (`bill_len`, `body_mass`). Chapter 10 explicitly loads `palmerpenguins::penguins` so column names (`bill_length_mm`, `body_mass_g`, etc.) match across all R versions.

## Contents by Chapter

| Chapter | Topic | Book Code & Datasets | Class Practice (Student Skeletons & Labs) |
|---|---|---|---|
| Chapter 1 | Getting Started with R | [`Book Code/Chapter 1`](Book%20Code/Chapter%201) (`Hello.R`, `ErrorMsg.R`) | — |
| Chapter 2 | The Absolute Basics | [`Book Code/Chapter 2`](Book%20Code/Chapter%202) (`Chapter2Code.R`) | [`Class Practice/Chapter 2`](Class%20Practice/Chapter%202) (`01_Absolute_Basics_Lab.R`) |
| Chapter 3 | R Data Structures | [`Book Code/Chapter 3`](Book%20Code/Chapter%203) (`Chapter3Code.R`) | [`Class Practice/Chapter 3`](Class%20Practice/Chapter%203) (3 scripts: vectors/factors, matrices/arrays/lists, data frames) |
| Chapter 4 | Importing and Exporting Data | [`Book Code/Chapter 4`](Book%20Code/Chapter%204) (`Chapter4Code.R`, `student_info.*`, `student_prof_info.xlsx`) | [`Class Practice/Chapter 4`](Class%20Practice/Chapter%204) (`01_Importing_and_Exporting_Data.R`) |
| Chapter 5 | Basic Data Visualization | [`Book Code/Chapter 5`](Book%20Code/Chapter%205) (`Chapter5Code.R`, `RPG.csv`) | [`Class Practice/Chapter 5`](Class%20Practice/Chapter%205) (3 scripts: base R, ggplot2, faceting & lab) |
| Chapter 6 | Conditional Statements and Functions | [`Book Code/Chapter 6`](Book%20Code/Chapter%206) (`Chapter6Code.R`) | [`Class Practice/Chapter 6`](Class%20Practice/Chapter%206) (3 scripts: booleans/`if`, `ifelse`/`switch`/functions, scope & lab) |
| Chapter 7 | Data Manipulation with `dplyr` | [`Book Code/Chapter 7`](Book%20Code/Chapter%207) (`Chapter7Code.R`) | [`Class Practice/Chapter 7`](Class%20Practice/Chapter%207) (3 scripts: pipe & row verbs, column verbs, summaries & lab) |
| Chapter 8 | Loops in R | [`Book Code/Chapter 8`](Book%20Code/Chapter%208) (`Chapter8Code.R`) | [`Class Practice/Chapter 8`](Class%20Practice/Chapter%208) (3 scripts: `for` loops, `while` loops, Rock-Paper-Scissors lab) |
| Chapter 9 | Data Analytics Concepts | *(Concept chapter — no code files)* | — |
| Chapter 10 | More Data Wrangling (`tidyr`, joins, missing values) | [`Book Code/Chapter 10`](Book%20Code/Chapter%2010) (`Chapter10Code.R`) | [`Class Practice/Chapter 10`](Class%20Practice/Chapter%2010) (2 scripts: pivoting & joins, `anti_join` & missing keys) |
| Chapter 11 | String Manipulation (`stringr`, regex, sentiment) | [`Book Code/Chapter 11`](Book%20Code/Chapter%2011) (`Chapter11Code.R`, `IMDB_Review_First100.csv`) | [`Class Practice/Chapter 11`](Class%20Practice/Chapter%2011) (3 R scripts + `02b_Regex_Exercises.txt`) |
| Chapter 12 | Time Series Analysis (`lubridate`, bike share) | [`Book Code/Chapter 12`](Book%20Code/Chapter%2012) (`Chapter12Code.R`, `hour.csv`, `FL_CO_MIN_D.csv`) | [`Class Practice/Chapter 12`](Class%20Practice/Chapter%2012) (2 scripts: date decisions, season vs. growth) |
| Chapter 13 | Advanced Data Visualization and Communication | [`Book Code/Chapter 13`](Book%20Code/Chapter%2013) (`Chapter13Code.R`, `daily_42101_2023.csv`) | [`Class Practice/Chapter 13`](Class%20Practice/Chapter%2013) (3 scripts: highlighting/annotation, `theme()`, maps) |
| Chapter 14 | Basics of Statistical Modeling | [`Book Code/Chapter 14`](Book%20Code/Chapter%2014) (`Chapter14Code.R`, `Wilcoxon's W.pdf`) | [`Class Practice/Chapter 14`](Class%20Practice/Chapter%2014) (3 scripts: distributions, hypothesis testing, ANOVA & MANOVA) |
| Chapter 15 | Predictive Analysis (correlation, linear & logistic regression) | [`Book Code/Chapter 15`](Book%20Code/Chapter%2015) (`Chapter15Code.R`, `StudentWellbeing.csv`) | [`Class Practice/Chapter 15`](Class%20Practice/Chapter%2015) (`01_Correlation_and_Linear_Regression.R`) |

## Datasets Summary

All datasets live inside [`Book Code/`](Book%20Code):

- **`Book Code/Chapter 4/student_info.{csv,txt}`**, **`student_info_no_headers.txt`**, **`student_prof_info.xlsx`** — Tabular files for practicing text, CSV, and multi-sheet Excel import/export (`student_info` and `prof_info` sheets).
- **`Book Code/Chapter 5/RPG.csv`** — 1,000 simulated RPG characters (`Armor`, `Weapon`, `Physical`, `Magic`, `Level`, logical `FBoss`, and 6 character `Class` values: `Battlemage`, `Knight`, `Magician`, `Sorcerer`, `Tank`, `Warrior`).
- **`Book Code/Chapter 11/IMDB_Review_First100.csv`** — 100 IMDB movie reviews with ground-truth `sentiment` labels (`positive` / `negative`).
- **`Book Code/Chapter 12/hour.csv`** — UCI Machine Learning Repository Capital Bikeshare (Washington, D.C.) hourly rental dataset (2011–2012, 17,379 rows).
- **`Book Code/Chapter 12/FL_CO_MIN_D.csv`** & **`Book Code/Chapter 13/daily_42101_2023.csv`** — EPA daily carbon monoxide monitoring data for Florida (Jan–Jul 2023) and the United States (Jan–Oct 2023).
- **`Book Code/Chapter 15/StudentWellbeing.csv`** — 120 simulated student survey records (`ID`, `Year`, `Sleep`, `Stress`, `Screen`, `Lonely`, `Prosocial`, `GPA`) for correlation and regression analysis.
