# =====================================================================
# R from Scratch: An Intro to Data Analytics — Class Practice
# Chapter 4 · Importing and Exporting Data
# Dr. Jasser Jasser
# ---------------------------------------------------------------------
# HOW TO USE THIS FILE
#  - Follow along and type your R code on the blank lines under each TODO.
#  - Run one line or block at a time with Ctrl/Cmd + Enter.
#  - PREDICT lines: write your guess in the comment BEFORE you run anything.
#  - QUESTION lines: answer as a comment in your own words.
#  - Data files live in Book Code/Chapter 4/ (or via the GitHub URLs below).
#
# Name: ______________________   Date: ______________
# =====================================================================


# =====================================================================
# PART 1 · WORKING DIRECTORY AND FINDING YOUR FILES  (§4.2.1)
# =====================================================================

# TODO 1.1  Print your current working directory using getwd().




# TODO 1.2  Use file.exists("student_info.csv") to check whether
# student_info.csv is in your current working directory.
# (If it returns FALSE, set your working directory to Book Code/Chapter 4/
# using Session -> Set Working Directory -> Choose Directory in RStudio.)




# QUESTION 1.3  If read.csv("student_info.csv") fails with
# "cannot open file ... No such file or directory", name three
# reasons why that happens.
#


# =====================================================================
# PART 2 · IMPORTING TEXT FILES WITH read.table()  (§4.2.2)
# =====================================================================

# PREDICT 2.1  What happens if you run read.table("student_info.txt")
# WITHOUT sep = ","? (Hint: "John Doe" has a space in it.)
#   Guess: ______________________

# TODO 2.2  Read student_info.txt properly with read.table(), specifying
# sep = "," and header = TRUE. Store it in df_txt and print it.




# TODO 2.3  Read student_info_no_headers.txt (note the plural "headers")
# with header = FALSE and col.names = c("ID", "Name", "Major").
# Store it in df_no_headers and print it.




# PREDICT 2.4  What happens if you read student_info_no_headers.txt
# with read.csv() (leaving header = TRUE by default)? How many rows
# will the data frame have, and what will the second column be named?
#   Rows: ______   Second column name: ______________
#
# TODO 2.5  Test your prediction by running read.csv("student_info_no_headers.txt").




# =====================================================================
# PART 3 · IMPORTING CSV FILES  (§4.2.3)
# =====================================================================

# TODO 3.1  Read student_info.csv locally with read.csv() and store it
# in df_csv. Inspect its structure with str(df_csv).




# PREDICT 3.2  If you read student_info.csv with header = FALSE, what
# class() will column V1 (the ID column) become, and why?
#   class(V1): ______________   Why: ______________________
#
# TODO 3.3  Run bad <- read.csv("student_info.csv", header = FALSE)
# and check str(bad).




# TODO 3.4  Read student_info.csv directly from GitHub using read.csv()
# with the URL below (already typed for you):
url_csv <- "https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%204/student_info.csv"




# =====================================================================
# PART 4 · IMPORTING EXCEL FILES WITH readxl  (§4.2.5)
# =====================================================================
# Install once if needed: install.packages("readxl")
library(readxl)

# TODO 4.1  List the sheet names inside student_prof_info.xlsx using
# excel_sheets("student_prof_info.xlsx").




# TODO 4.2  Read the first sheet of student_prof_info.xlsx using
# read_excel(). Store it in df_students and check class(df_students).




# TODO 4.3  Read the second sheet ("prof_info") using the sheet argument.
# Store it in df_prof and print it.




# QUESTION 4.4  Compare class(df_csv$ID) and class(df_students$ID).
# Why are they different?
#


# =====================================================================
# PART 5 · EXPORTING DATA FROM R  (§4.4)
# =====================================================================
# Already typed for you: a small data frame to practice exporting.
df_out <- data.frame(
  ID    = c(1, 2, 3, 4, 5),
  Name  = c("John", "Jane", "Jim", "Jill", "Jack"),
  Major = c("Math", "Physics", "Chemistry", "Biology", "Computer Science")
)

# TODO 5.1  Export df_out to "student_info_exported.csv" using
# write.csv(..., row.names = FALSE).




# TODO 5.2  Export df_out to a tab-separated text file
# "student_info_exported.txt" using write.table() with sep = "\t",
# row.names = FALSE, and quote = FALSE.




# TODO 5.3  Load writexl (install once with install.packages("writexl"))
# and export df_out to "student_info_exported.xlsx" using write_xlsx().




# TODO 5.4  Read "student_info_exported.csv" back into R and check
# whether it matches df_out using identical() or str().




# =====================================================================
# QUICK REFERENCE
# =====================================================================
# getwd()                                        current working directory
# file.exists("file.csv")                        check if a file is found
# read.table(f, sep = ",", header = TRUE)        general text import
# read.csv(f)                                    comma-separated (header = TRUE)
# read.csv2(f) / read.delim(f)                   semicolon / tab-separated
# readxl::excel_sheets(f)                        list Excel sheet names
# readxl::read_excel(f, sheet = "prof_info")     read a specific Excel sheet
# write.csv(df, f, row.names = FALSE)            export clean CSV
# writexl::write_xlsx(df, f)                     export Excel workbook
# =====================================================================
