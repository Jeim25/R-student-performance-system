compute_final_average <- function(midterm, final_exam){
  round(midterm * MIDTERM_WEIGHT + final_exam * FINAL_WEIGHT, 2)
}

compute_remarks <- function(final_average){
  ifelse(final_average >= PASSING_MARK, 'Passed', 'Failed')
}

next_student_id <- function(df){
  if(nrow(df) == 0) 
    FIRST_ID 
  else 
    as.integer(max(df$StudentId) + 1L)
}

read_nonempty <- function(prompt){
  repeat{
    x <- trimws(readline(prompt))
    if (nchar(x) > 0) 
      return(x)
    writeLines('Input cannot be empty. Try again.')
  }
}

read_number <- function(prompt, min_val, max_val){
  repeat{
    x <- suppressWarnings(as.numeric(readline(prompt)))
    if (!is.na(x) && x >= min_val && x <= max_val) 
      return(x)
    writeLines(paste('Enter a number from', min_val, 'to', max_val))
  }
}

read_integer <- function(prompt, min_val, max_val){
  repeat{
    x <- suppressWarnings(as.numeric(readline(prompt)))
    if (!is.na(x) && x == round(x) && x >= min_val && x <= max_val) 
      return(as.integer(x))
    writeLines(paste('Enter a whole number from', min_val, 'to', max_val))
  }
}

read_program <- function(){
  repeat{
    x <- toupper(trimws(readline(paste0('Program (', paste(PROGRAMS, collapse = '/'), '): '))))
    if (x %in% PROGRAMS) 
      return(x)
    writeLines(paste('Invalid program. Choose from:', paste(PROGRAMS, collapse = ', ')))
  }
}

read_yes_no <- function(prompt){
  repeat{
    x <- tolower(trimws(readline(paste0(prompt, ' (y/n): '))))
    if (x %in% c('y', 'n')) 
      return(x == 'y')
    writeLines('Please type y or n.')
  }
}