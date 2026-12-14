source('config.R')
source('helpers.R')
source('crud.R')
source('search_persist.R')
source('analytics.R')
source('plots.R')

show_menu <- function() {
  writeLines(c(
    '',
    '===== Student Performance & Academic Analytics System =====',
    '1. Add Record',
    '2. View All Records',
    '3. Search / Filter',
    '4. Update Grades',
    '5. Delete Record',
    '6. Summary Statistics',
    '7. Generate Plots',
    '8. Save CSV',
    '9. Load CSV',
    '0. Exit'
  ))
}

run_system <- function() {
  student_records <- load_csv()
  repeat {
    show_menu()
    choice <- trimws(readline('Enter choice: '))
    if (choice == '0') {
      save_csv(student_records)
      writeLines('Goodbye!')
      break
    }
    switch(choice,
           '1' = { student_records <- add_record(student_records); save_csv(student_records) },
           '2' = view_records(student_records),
           '3' = search_filter(student_records),
           '4' = { student_records <- update_grades(student_records); save_csv(student_records) },
           '5' = { student_records <- delete_record(student_records); save_csv(student_records) },
           '6' = summary_stats(student_records),
           '7' = { plot_pass_fail(student_records); plot_attendance_vs_average(student_records) },
           '8' = save_csv(student_records, quiet = FALSE),
           '9' = { student_records <- load_csv(quiet = FALSE) },
           writeLines('Invalid choice. Enter a number from 0 to 9.')
    )
  }
}

run_system()