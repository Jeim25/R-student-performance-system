make_sample_df <- function(){
  df <- data.frame(
    StudentId = 2026001:2026006,
    FullName = c('Juan Dela Cruz', 'Maria Santos', 'Ana Reyes', 'Paolo Garcia', 'Liza Mendoza', 'Carlo Bautista'),
    Program = c('BSIT', 'BSCS', 'BSIS', 'BSIT', 'BSCS', 'BSIS'),
    YearLevel = c(1L, 2L, 3L, 4L, 2L, 3L),
    MidtermGrade = c(88, 70, 92, 65, 78, 81),
    FinalExamGrade = c(90, 68, 85, 72, 80, 60),
    AttendanceRate = c(98, 75, 95, 60, 88, 82),
    stringsAsFactors = FALSE
  )
  df$FinalAverage <- compute_final_average(df$MidtermGrade, df$FinalExamGrade)
  df$Remarks      <- compute_remarks(df$FinalAverage)
  df$DateRecorded <- Sys.Date()
  df
}