add_record <- function(df){
  writeLines('--- Add Student Record ---')

  full_name <- read_nonempty('Full name: ')
  program <- read_program()
  year_level <- read_integer('Year level (1-4): ', 1, 4)
  midterm_grade <- read_number('Midterm grade (0-100): ', 0, 100)
  final_exam_grade <- read_number('Final exam grade (0-100): ', 0, 100)
  attendance_rate <- read_number('Attendance rate (0-100): ', 0, 100)

  new_id <- next_student_id(df)
  final_average <- compute_final_average(midterm_grade, final_exam_grade)
  remarks <- compute_remarks(final_average)

  new_row <- data.frame(
    StudentId = as.integer(new_id),
    FullName = full_name,
    Program = program,
    YearLevel = as.integer(year_level),
    MidtermGrade = midterm_grade,
    FinalExamGrade = final_exam_grade,
    AttendanceRate = attendance_rate,
    FinalAverage = final_average,
    Remarks = remarks,
    DateRecorded = Sys.Date(),
    stringsAsFactors = FALSE
  )

  df <- rbind(df, new_row)
  writeLines(paste('Record added with Student ID', new_id))
  df
}

view_records <- function(df){
  writeLines('--- Student Records ---')

  if (nrow(df) == 0) {
    writeLines('No records yet.')
  } else {
    print(df, row.names = FALSE)
  }

  invisible(df)
}

update_grades <- function(df){
  writeLines('update_grades: not implemented yet'); 
  df 
}

delete_record <- function(df){
  writeLines('delete_record: not implemented yet'); 
  df 
}