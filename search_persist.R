search_filter <- function(df) {
  if (nrow(df) == 0) {
    writeLines("No records yet.")
    return(invisible(df))
  }
  
  repeat {
    writeLines("")
    writeLines("--- Search / Filter ---")
    writeLines("1. By Program")
    writeLines("2. By Remarks (Passed / Failed)")
    writeLines("0. Back")
    choice <- read_integer("Choose an option: ", 0, 2)
    
    if (choice == 0) {
      break
    }
    
    if (choice == 1) {
      chosen <- read_program()
      matches <- dplyr::filter(df, Program == chosen)
    } else {
      writeLines("1. Passed")
      writeLines("2. Failed")
      remark_choice <- read_integer("Choose remarks: ", 1, 2)
      chosen <- if (remark_choice == 1) "Passed" else "Failed"
      matches <- dplyr::filter(df, Remarks == chosen)
    }
    
    writeLines("")
    if (nrow(matches) == 0) {
      writeLines("No matching records.")
    } else {
      print(matches, row.names = FALSE)
    }
  }
  
  invisible(df)
}

save_csv <- function(df, file = CSV_FILE, quiet = TRUE) {
  write.csv(df, file, row.names = FALSE)
  
  if (!quiet) {
    writeLines(paste0("Saved ", nrow(df), " records to ", file))
  }
  
  invisible(df)
}

load_csv <- function(file = CSV_FILE, quiet = TRUE) {
  if (!file.exists(file)) {
    if (!quiet) writeLines(paste0("No file named ", file, " found. Starting with an empty data set."))
    return(create_empty_df())
  }
  
  data <- tryCatch(
    read.csv(file, stringsAsFactors = FALSE),
    error = function(e) NULL
  )
  
  if (is.null(data) || !identical(names(data), names(create_empty_df()))) {
    writeLines("Warning: the CSV file is invalid. Starting with an empty data set.")
    return(create_empty_df())
  }
  
  data$StudentId       <- as.integer(data$StudentId)
  data$FullName        <- as.character(data$FullName)
  data$Program         <- as.character(data$Program)
  data$YearLevel       <- as.integer(data$YearLevel)
  data$MidtermGrade    <- as.numeric(data$MidtermGrade)
  data$FinalExamGrade  <- as.numeric(data$FinalExamGrade)
  data$AttendanceRate  <- as.numeric(data$AttendanceRate)
  data$FinalAverage    <- as.numeric(data$FinalAverage)
  data$Remarks         <- as.character(data$Remarks)
  data$DateRecorded    <- as.Date(as.character(data$DateRecorded))
  
  if (!quiet) {
    writeLines(paste0("Loaded ", nrow(data), " records"))
  }
  
  data
}