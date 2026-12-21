# Student Performance & Academic Analytics System
 
![R](https://img.shields.io/badge/R-276DC3?logo=r&logoColor=white)
![dplyr](https://img.shields.io/badge/dplyr-tidyverse-1f425f)
![ggplot2](https://img.shields.io/badge/ggplot2-tidyverse-1f425f)
![RStudio](https://img.shields.io/badge/RStudio-75AADB?logo=rstudioide&logoColor=white)
 
A menu-driven console application, built in R, that manages student academic records, saves them to a CSV file, computes descriptive statistics, and visualizes class performance with ggplot2.
 
Final project for **R Programming**, BS Computer Science, Polytechnic University of the Philippines (PUP Manila).
 
---
 
## Table of Contents
 
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Getting Started](#getting-started)
- [How to Use](#how-to-use)
- [Data Model](#data-model)
- [Business Rules](#business-rules)
- [Project Structure](#project-structure)
- [Sample Data](#sample-data)
- [Team and Contributions](#team-and-contributions)
- [Development Workflow](#development-workflow)
 
---
 
## Features
 
- **Create**: add a student record with validated input and an auto-generated Student ID.
- **Read**: view all records in a table.
- **Search / Filter**: filter records by Program or by Remarks (Passed or Failed) using `dplyr::filter()`.
- **Update**: change a student's midterm and final exam grades. `FinalAverage` and `Remarks` are recalculated automatically.
- **Delete**: remove a record after a yes/no confirmation.
- **Persistence**: records are loaded from `student_records.csv` on startup and saved after every add, update and delete. Manual Save and Load are also available from the menu.
- **Statistical summary**: overall and per-program mean, median, standard deviation, highest and lowest `FinalAverage`, and passing rate.
- **Data visualization**: two ggplot2 charts saved as PNG files.
 
## Tech Stack
 
| Tool | Purpose |
|---|---|
| R | Core language |
| RStudio | Development environment and console runtime |
| dplyr | Filtering and grouped summaries |
| ggplot2 | Charts |
| Git and GitHub | Version control and team collaboration |
 
Only base R, `dplyr` and `ggplot2` are used.
 
---
 
## Getting Started
 
### Prerequisites
 
- [R](https://cran.r-project.org/) and [RStudio](https://posit.co/download/rstudio-desktop/)
- Git
 
### Installation
 
1. Clone the repository:
 
   ```bash
   git clone https://github.com/<your-username>/student-performance-system.git
   ```
 
2. Open `StudentPerformance.Rproj` in RStudio. This sets the working directory to the project folder.
 
3. Install the required packages (one time only):
 
   ```r
   install.packages(c("dplyr", "ggplot2"))
   ```
 
### Run the program
 
1. Open `main.R` in RStudio.
2. Click **Source** (top right of the editor).
3. Use the menu in the RStudio Console.
 
> **Note:** The program must be run inside RStudio. It relies on `readline()`, which does not wait for input when the script is run with `Rscript`.
 
---
 
## How to Use
 
When the program starts, it loads any saved records and shows this menu:
 
| Option | Action | Description |
|---|---|---|
| 1 | Add Record | Enter name, program, year level, midterm, final exam and attendance |
| 2 | View All Records | Print every record |
| 3 | Search / Filter | Filter by Program or by Remarks |
| 4 | Update Grades | Enter a Student ID, then the new midterm and final exam grades |
| 5 | Delete Record | Enter a Student ID and confirm with `y` or `n` |
| 6 | Summary Statistics | Overall and per-program statistics |
| 7 | Generate Plots | Create and save both charts |
| 8 | Save CSV | Manually write the records to `student_records.csv` |
| 9 | Load CSV | Manually reload the records from `student_records.csv` |
| 0 | Exit | Save and quit |
 
The program starts with **0 records** the first time it runs. Records you add are saved to `student_records.csv` in the project folder.
 
### Charts
 
Option 7 saves two charts to the `plots/` folder:
 
| File | Chart |
|---|---|
| `plots/pass_fail_by_program.png` | Bar chart of Passed vs Failed counts, grouped by Program |
| `plots/attendance_vs_average.png` | Scatter plot of AttendanceRate vs FinalAverage, with a regression trendline |
 
<!--
Add screenshots here once the project is final, for example:
 
![Main menu](docs/screenshots/menu.png)
![Pass vs Failed by Program](docs/screenshots/plot1.png)
![Attendance vs Final Average](docs/screenshots/plot2.png)
-->
 
---
 
## Data Model
 
Records are stored in an in-memory `data.frame` called `student_records` with 10 columns, and persisted to a CSV file.
 
| # | Column | Type | Description |
|---|---|---|---|
| 1 | `StudentId` | integer | Unique ID, auto-increments starting at 2026001 |
| 2 | `FullName` | character | Student's full name (cannot be empty) |
| 3 | `Program` | character | `BSIT`, `BSCS` or `BSIS` |
| 4 | `YearLevel` | integer | 1 to 4 |
| 5 | `MidtermGrade` | numeric | 0 to 100 |
| 6 | `FinalExamGrade` | numeric | 0 to 100 |
| 7 | `AttendanceRate` | numeric | 0 to 100 |
| 8 | `FinalAverage` | numeric | Computed: `MidtermGrade * 0.40 + FinalExamGrade * 0.60` |
| 9 | `Remarks` | character | Computed: `Passed` if `FinalAverage >= 75`, otherwise `Failed` |
| 10 | `DateRecorded` | Date | Date the record was encoded (`Sys.Date()`) |
 
## Business Rules
 
- **Student ID**: the first record gets `2026001`. Each new record gets the highest existing ID plus 1.
- **Program**: only `BSIT`, `BSCS` and `BSIS` are accepted. Any other value is rejected and re-asked.
- **Input validation**: names cannot be empty, year level must be a whole number from 1 to 4, and grades and attendance must be numbers from 0 to 100.
- **Computed columns**: `FinalAverage` and `Remarks` are never typed in by the user. They are recalculated whenever grades change.
- **Passing mark**: 75.
- **Delete**: always asks for confirmation before removing a record.
- **Statistics on small groups**: the standard deviation of a program with only one student is `NA`.
 
---
 
## Project Structure
 
```
student-performance-system/
├── main.R                # Entry point: menu loop, auto-load and auto-save
├── config.R              # Libraries, constants, empty data.frame definition
├── helpers.R             # Shared input validation and grade calculations
├── crud.R                # add_record, view_records, update_grades, delete_record
├── search_persist.R      # search_filter, save_csv, load_csv
├── analytics.R           # summary_stats
├── plots.R               # plot_pass_fail, plot_attendance_vs_average
├── dev_sample.R          # Sample data for testing only (not used by main.R)
├── demo/
│   ├── state_A.csv       # Demo data before the Create/Update/Delete demo
│   └── state_B.csv       # Demo data after it (used for filter, stats and charts)
├── student_records.csv   # Generated at runtime (git-ignored)
├── plots/                # Generated charts (git-ignored)
├── StudentPerformance.Rproj
└── README.md
```
 
`main.R` loads the other scripts with `source()`. Every data function takes the `student_records` data.frame as an argument and returns the updated data.frame.
 
---
 
## Sample Data
 
`dev_sample.R` provides `make_sample_df()` for testing. It is never loaded by `main.R`, because the real program must start empty.
 
| Full name | Program | Year | Midterm | Final | Attendance | Final average | Remarks |
|---|---|---|---|---|---|---|---|
| Juan Dela Cruz | BSIT | 1 | 88 | 90 | 98 | 89.2 | Passed |
| Maria Santos | BSCS | 2 | 70 | 68 | 75 | 68.8 | Failed |
| Ana Reyes | BSIS | 3 | 92 | 85 | 95 | 87.8 | Passed |
| Paolo Garcia | BSIT | 4 | 65 | 72 | 60 | 69.2 | Failed |
| Liza Mendoza | BSCS | 2 | 78 | 80 | 88 | 79.2 | Passed |
| Carlo Bautista | BSIS | 3 | 81 | 60 | 82 | 68.4 | Failed |
 
To try it without typing records in, run this in the Console:
 
```r
source("config.R")
source("helpers.R")
source("dev_sample.R")
df <- make_sample_df()
```
 
### Demo data states
 
The `demo/` folder holds two ready-made CSV files, used to record the demo video from a consistent starting point.
 
| File | Records | Use |
|---|---|---|
| `demo/state_A.csv` | 6 | Starting data for the Create, Read, Update and Delete demo: the first 5 sample students plus a test student to delete |
| `demo/state_B.csv` | 6 | Data after that demo, used for Search/Filter, CSV export, statistics and charts |
 
To load one, copy it over the program's data file, then click **Source** on `main.R`:
 
```r
file.copy("demo/state_B.csv", "student_records.csv", overwrite = TRUE)
```
 
---
 
## Team and Contributions
 
| Member | GitHub | Branch | Responsibility |
|---|---|---|---|
| Member 1 (Team Leader): Jeim Vincent Ushiyama | [@Jeim25](https://github.com/Jeim25) | `UshiyamaJeimVincent` | `main.R`, `config.R`, `helpers.R`, repository setup, integration, documentation |
| Member 2: Kerr Matthew Nallos | [@kerr72104](https://github.com/kerr72104) | `NallosKerrMatthew` | `crud.R` (Create, Read, Update, Delete) |
| Member 3: Will Andrew Mercado | [@MercxW](https://github.com/MercxW) | `MercadoWillAndrew` | `search_persist.R` (Search/Filter, Save/Load CSV) |
| Member 4: Rainier Absalon | [@iMHEOW](https://github.com/iMHEOW) | `AbsalonRainier` | `analytics.R`, `plots.R` (Statistics, ggplot2 charts) |
 
---
 
## Development Workflow
 
### Branching
 
- `main` holds the stable, integrated version. Nobody pushes to it directly.
- Each member works on their own `LastNameFirstName` branch and merges into `main` through a pull request.
 
### Commit conventions
 
Start every commit message with a type, a colon and a short description in lowercase.
 
| Type | Use it for | Example |
|---|---|---|
| `feat:` | A new function or feature | `feat: add delete_record with confirmation` |
| `fix:` | A bug fix | `fix: recalculate Remarks after a grade update` |
| `chore:` | Maintenance that does not change behavior | `chore: add plots folder to .gitignore` |
| `docu:` | Documentation only | `docu: add run instructions to README` |
 
### Pull request flow
 
1. **Code** on your own branch and test it.
2. **Commit** your changes using the conventions above, then push.
3. **Open a pull request** into `main` with a title in the same format.
4. **Wait for feedback** from the team leader. Fix any requested changes on the same branch and push again.
5. The leader merges once the pull request is approved.
 
---
 
## Academic Note
 
This project was built for educational purposes as a course requirement for R Programming at PUP Manila.
 
