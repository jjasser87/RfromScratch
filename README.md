# R from Scratch: An Intro to Data Analytics

Companion code and datasets for **Dr. Jasser Jasser's** textbook *R from Scratch: An Intro to Data Analytics* (used in **DTA 250: Fundamentals of Data Science and Analytics** at Rollins College).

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

## Repository Contents

| Chapter | Topic | Scripts & Datasets |
|---|---|---|
| [Chapter 1](Chapter%201) | Getting Started with R | `Hello.R`, `ErrorMsg.R` |
| [Chapter 2](Chapter%202) | The Absolute Basics | `Chapter2Code.R` |
| [Chapter 3](Chapter%203) | R Data Structures | `Chapter3Code.R` |
| [Chapter 4](Chapter%204) | Importing and Exporting Data | `Chapter4Code.R`, `student_info.csv`, `student_info.txt`, `student_info_no_headers.txt`, `student_prof_info.xlsx` |
| [Chapter 5](Chapter%205) | Basic Data Visualization | `Chapter5Code.R`, `RPG.csv` |
| [Chapter 6](Chapter%206) | Conditional Statements and Functions | `Chapter6Code.R` |
| [Chapter 7](Chapter%207) | Data Manipulation with `dplyr` | `Chapter7Code.R` |
| [Chapter 8](Chapter%208) | Loops in R | `Chapter8Code.R` |
| Chapter 9 | Data Analytics Concepts | *(Concept chapter — no code files)* |
| [Chapter 10](Chapter%2010) | More Data Wrangling (`tidyr`, joins, missing values) | `Chapter10Code.R` |
| [Chapter 11](Chapter%2011) | String Manipulation (`stringr`, regex, sentiment) | `Chapter11Code.R`, `IMDB_Review_First100.csv` |
| [Chapter 12](Chapter%2012) | Time Series Analysis (`lubridate`, bike share) | `Chapter12Code.R`, `hour.csv`, `FL_CO_MIN_D.csv` |
| [Chapter 13](Chapter%2013) | Advanced Data Visualization and Communication | `Chapter13Code.R`, `daily_42101_2023.csv` |
| [Chapter 14](Chapter%2014) | Basics of Statistical Modeling | `Chapter14Code.R`, `Wilcoxon's W.pdf` |
| [Chapter 15](Chapter%2015) | Predictive Analysis (correlation, linear & logistic regression) | `Chapter15Code.R`, `StudentWellbeing.csv` |

## Datasets Summary

- **`Chapter 4/student_info.{csv,txt}`**, **`student_info_no_headers.txt`**, **`student_prof_info.xlsx`** — Small tabular files for practicing text, CSV, and multi-sheet Excel import/export (`student_info` and `prof_info` sheets).
- **`Chapter 5/RPG.csv`** — 1,000 simulated RPG characters (`Armor`, `Weapon`, `Physical`, `Magic`, `Level`, logical `FBoss`, and 6 character `Class` values: `Battlemage`, `Knight`, `Magician`, `Sorcerer`, `Tank`, `Warrior`).
- **`Chapter 11/IMDB_Review_First100.csv`** — 100 IMDB movie reviews with ground-truth `sentiment` labels (`positive` / `negative`).
- **`Chapter 12/hour.csv`** — UCI Machine Learning Repository Capital Bikeshare (Washington, D.C.) hourly rental dataset (2011–2012, 17,379 rows).
- **`Chapter 12/FL_CO_MIN_D.csv`** & **`Chapter 13/daily_42101_2023.csv`** — EPA daily carbon monoxide monitoring data for Florida (Jan–Jul 2023) and the United States (Jan–Oct 2023).
- **`Chapter 15/StudentWellbeing.csv`** — 120 simulated student survey records (`ID`, `Year`, `Sleep`, `Stress`, `Screen`, `Lonely`, `Prosocial`, `GPA`) for correlation and regression analysis.
