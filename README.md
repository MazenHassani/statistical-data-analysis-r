# DS406 — Statistical Data Analysis in R

Statistical Data Analysis course (DS406) from [Harbour.Space University](https://harbour.space), M6 module, 2020–2021 Barcelona cohort. Taught by Leah Isakov.

This repository contains all lecture materials, homework assignments, quizzes, midterm/final exams, and a presentation — implemented in R.

---

## 📁 Folder Structure

| Folder | Contents |
|---|---|
| `Lecture0` | Intro lecture — slides and code examples |
| `Lecture1` | Lecture 1 — slides, code, and data files |
| `Lecture2` – `Lecture11` | Subsequent lectures (same structure) |
| `HW1` – `HW4` | Homework assignments with R scripts and solutions |
| `MidTermExam` | Midterm exam prompt and R solution code |
| `FinalExam` | Final exam prompts, R solution scripts, and data |
| `Quiz1` – `Quiz2` | In-class quizzes and solutions |
| `Presentation` | Final course presentation (PowerPoint) |
| `Statistics_problems-master` | Supplementary statistics problems |

---

## 🛠 Software & Packages

**Required:**
- [R](https://cran.r-project.org/) (≥ 4.0 recommended)
- [RStudio](https://posit.co/download/rstudio-desktop/)

**R Packages used across the course:**

| Package | Purpose |
|---|---|
| `tidyverse` | Data wrangling and visualization |
| `ggplot2` | Plotting (included in tidyverse) |
| `readxl` | Reading Excel files |
| `DescTools` | Descriptive statistics utilities |
| `distributions3` | Probability distributions |
| `Rmisc` | Summary statistics helpers |
| `epitools` | Epidemiological statistics |
| `hrbrthemes` | ggplot2 themes |
| `DiagrammeR` | Graph/diagram rendering |
| `data.tree` | Hierarchical tree structures |

Install all at once:

```r
install.packages(c(
  "tidyverse", "ggplot2", "readxl", "DescTools",
  "distributions3", "Rmisc", "epitools",
  "hrbrthemes", "DiagrammeR", "data.tree"
))
```

---

## ▶️ How to Run

1. Open **RStudio**
2. Navigate to any folder (e.g., `Lecture1/`, `HW1/`)
3. Open a `.R` or `.Rmd` file
4. Run the script with **Ctrl+Shift+Enter** (run all) or **Ctrl+Enter** (run line)

Data files (`.csv`, `.xlsx`) are included alongside each script — no additional downloads needed.

---

## 📄 Course Info

- **Course:** DS406 Statistical Data Analysis
- **University:** Harbour.Space University, Barcelona
- **Year:** 2020–2021
- **Instructor:** Leah Isakov
- **Student:** Mazen Hassani
