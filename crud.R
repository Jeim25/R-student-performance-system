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
  writeLines(paste('Record added with Student ID', new_id,
                   '| Final average:', final_average, '| Remarks:', remarks))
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
  writeLines('--- Update Grades ---')

  if (nrow(df) == 0) {
    writeLines('No records yet.')
    return(df)
  }

  student_id <- read_integer('Student ID (0 to cancel): ', 0, 99999999)
  if (student_id == 0) {
    writeLines('Cancelled.')
    return(df)
  }

  row_index <- which(df$StudentId == student_id)

  if (length(row_index) == 0) {
    writeLines('Student not found.')
    return(df)
  }

  writeLines('Current grades:')
  print(df[row_index, c('StudentId', 'FullName', 'MidtermGrade', 'FinalExamGrade', 'FinalAverage', 'Remarks')],
        row.names = FALSE)

  new_midterm_grade <- read_number('New midterm grade (0-100): ', 0, 100)
  new_final_exam_grade <- read_number('New final exam grade (0-100): ', 0, 100)

  df$MidtermGrade[row_index] <- new_midterm_grade
  df$FinalExamGrade[row_index] <- new_final_exam_grade
  df$FinalAverage[row_index] <- compute_final_average(new_midterm_grade, new_final_exam_grade)
  df$Remarks[row_index] <- compute_remarks(df$FinalAverage[row_index])

  writeLines('Updated grades:')
  print(df[row_index, c('StudentId', 'FullName', 'MidtermGrade', 'FinalExamGrade', 'FinalAverage', 'Remarks')],
        row.names = FALSE)
  df
}

delete_record <- function(df){
  writeLines('--- Delete Record ---')

  if (nrow(df) == 0) {
    writeLines('No records yet.')
    return(df)
  }

  student_id <- read_integer('Student ID (0 to cancel): ', 0, 99999999)
  if (student_id == 0) {
    writeLines('Cancelled.')
    return(df)
  }

  row_index <- which(df$StudentId == student_id)

  if (length(row_index) == 0) {
    writeLines('Student not found.')
    return(df)
  }

  print(df[row_index, ], row.names = FALSE)

  if (read_yes_no('Delete this record?')) {
    df <- df[df$StudentId != student_id, ]
    rownames(df) <- NULL
    writeLines(paste('Deleted student', student_id))
  } else {
    writeLines('Delete cancelled.')
  }

  df
}