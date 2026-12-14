library(dplyr)
library(ggplot2)

PROGRAMS <- c('BSIT', 'BSCS', 'BSIS')
CSV_FILE <- 'student_records.csv'
PLOTS_DIR <- 'plots'
PASSING_MARK <- 75
MIDTERM_WEIGHT <- 0.40
FINAL_WEIGHT <- 0.60
FIRST_ID <- 20260001L

create_empty_df <- function(){
  data.frame(
    StudentId = integer(),
    FullName = character(),
    Program = character(),
    YearLevel = integer(),
    MidtermGrade = numeric(),
    FinalExamGrade = numeric(),
    AttendanceRate = numeric(),
    FinalAverage = numeric(),
    Remarks = character(),
    DataRecorded = as.Date(character()),
    stringsAsFactors = FALSE
  )
}