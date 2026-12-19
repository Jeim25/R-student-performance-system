plot_pass_fail <- function(df) {
  if (nrow(df) == 0) {
    cat("No records available to plot Passed vs Failed.\n")
    return(invisible(NULL))
  }
  
  dir.create(PLOTS_DIR, showWarnings = FALSE)
  
  max_count <- max(as.vector(table(df$Program, df$Remarks)), 1, na.rm = TRUE)
  
  p <- ggplot(df, aes(x = Program, fill = Remarks)) +
    geom_bar(position = "dodge") +
    scale_y_continuous(
      breaks = seq(0, max_count, by = 1),
      limits = c(0, max_count + 1)
    ) +
    labs(
      title = "Passed vs Failed by Program",
      x = "Program",
      y = "Number of students"
    )
  
  ggsave(
    filename = file.path(PLOTS_DIR, "pass_fail_by_program.png"),
    plot = p,
    width = 7,
    height = 5
  )
  
  print(p)
  invisible(p)
}



plot_attendance_vs_average <- function(df) {
  if (nrow(df) < 2) {
    cat("At least 2 records are needed for the regression plot.\n")
    return(invisible(NULL))
  }
  
  dir.create(PLOTS_DIR, showWarnings = FALSE)
  
  p <- ggplot(df, aes(x = AttendanceRate, y = FinalAverage)) +
    geom_point() +
    geom_smooth(method = "lm", formula = y ~ x) +
    labs(
      title = "Attendance Rate vs Final Average",
      x = "Attendance Rate",
      y = "Final Average"
    )
  
  ggsave(
    filename = file.path(PLOTS_DIR, "attendance_vs_average.png"),
    plot = p,
    width = 7,
    height = 5
  )
  
  print(p)
  invisible(p)
}
