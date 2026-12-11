# R From Scratch: An Intro to Data Analytics
# Chapter 4: Data Importing and Exporting in R

# Working Directory ----
# Check the current working directory
getwd()

# You can check whether a file exists in your working directory before reading it
file.exists("student_info.csv")

# Importing Data From Text Files ----
# Read a comma-separated text file with a header row
# (Ensure your working directory is set to Chapter 4, or use the GitHub URLs below)
df_txt <- read.table("student_info.txt", sep = ",", header = TRUE)
df_txt

# Read a text file with no header row and supply column names
# Note: the file name is plural: student_info_no_headers.txt
df_no_headers <- read.table(
  "student_info_no_headers.txt",
  sep = ",",
  header = FALSE,
  col.names = c("ID", "Name", "Major")
)
df_no_headers

# Importing Data From CSV Files ----
# read.csv() defaults to sep = "," and header = TRUE
df_csv <- read.csv("student_info.csv")
df_csv

# You can also read a CSV directly from the book's GitHub repository
df_url <- read.csv("https://raw.githubusercontent.com/jjasser87/RfromScratch/main/Book%20Code/Chapter%204/student_info.csv")
df_url

# Importing Data From Excel Files ----
# Load the readxl package (install once with install.packages("readxl"))
library(readxl)

# Inspect the available sheet names in the workbook
excel_sheets("student_prof_info.xlsx")

# Read data from the first sheet (student_info)
df_excel <- read_excel("student_prof_info.xlsx")
df_excel

# Read data from a specific sheet (prof_info)
df_prof <- read_excel("student_prof_info.xlsx", sheet = "prof_info")
df_prof

# Exporting Data From R ----
# Create a simple data frame to export
df_export <- data.frame(
  ID = c(1, 2, 3, 4, 5),
  Name = c("John", "Jane", "Jim", "Jill", "Jack"),
  Major = c("Math", "Physics", "Chemistry", "Biology", "Computer Science")
)
df_export
str(df_export)

# Export to a temporary directory so running this script does not clutter your repo folder
# (Replace tempdir() with "." or omit file.path() to save into your working directory)
out_dir <- tempdir()

# Export to a text file (with quotes by default)
write.table(
  df_export,
  file.path(out_dir, "student_info_exported.txt"),
  sep = ",",
  row.names = FALSE
)

# Export to a text file without quotes
write.table(
  df_export,
  file.path(out_dir, "student_info_exported_no_quotes.txt"),
  sep = ",",
  row.names = FALSE,
  quote = FALSE
)

# Export to a CSV file (recommended)
write.csv(
  df_export,
  file.path(out_dir, "student_info_exported.csv"),
  row.names = FALSE
)

# Export to an Excel file using writexl::write_xlsx()
# (install once with install.packages("writexl"))
library(writexl)
write_xlsx(df_export, file.path(out_dir, "student_info_exported.xlsx"))
