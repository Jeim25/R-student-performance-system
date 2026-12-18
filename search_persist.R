search_filter <- function(df){
  writeLines('search_filter: not implemented yet'); 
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