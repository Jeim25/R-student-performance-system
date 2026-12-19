summary_stats <- function(df) {
  if (nrow(df) == 0) {
    cat("No records to summarize.\n")
    return(invisible(df))
  }
  
  overall <- data.frame(
    Students = nrow(df),
    Mean = round(mean(df$FinalAverage), 2),
    Median = round(median(df$FinalAverage), 2),
    SD = round(sd(df$FinalAverage), 2),
    Highest = round(max(df$FinalAverage), 2),
    Lowest = round(min(df$FinalAverage), 2),
    PassingRate = round(mean(df$Remarks == "Passed") * 100, 2),
    stringsAsFactors = FALSE
  )
  
  grouped_df <- group_by(df, Program)
  by_program <- summarise(
    grouped_df,
    Students = n(),
    Mean = round(mean(FinalAverage), 2),
    Median = round(median(FinalAverage), 2),
    SD = round(sd(FinalAverage), 2),
    Highest = round(max(FinalAverage), 2),
    Lowest = round(min(FinalAverage), 2),
    PassingRate = round(mean(Remarks == "Passed") * 100, 2),
    .groups = "drop"
  )
  
  cat("\n------- Overall Summary -------\n")
  print(overall, row.names = FALSE)
  
  cat("\n------- Summary by Program -------\n")
  print(as.data.frame(by_program), row.names = FALSE)
  
  invisible(df)
}
