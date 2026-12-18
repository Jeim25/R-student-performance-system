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

load_csv <- function(file = CSV_FILE, quiet = TRUE){
  create_empty_df() 
}