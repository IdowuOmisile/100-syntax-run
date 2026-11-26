# ▶ The 100 Syntax Run

**One task. Four languages. Every Thursday.**
100 everyday data tricks in **SPSS, Stata, R and Python**, from raw data to ready data.

by Dr. Idowu Omisile · Select. Run. Wonder.
Follow on LinkedIn: [linkedin.com/in/idowuomisile](https://www.linkedin.com/in/idowuomisile) · #100SyntaxRun

Free to use. Practice data only: no real people.

---

## How to use it (4 steps)

1. **Download** this repository: green **Code** button → **Download ZIP**, then unzip it.
2. **Put the practice data and the script in one folder**, for example `C:\SyntaxRun`.
   The practice data is in the [`data`](data) folder.
3. **Open the script for your software** and change only the lines marked `NAMES`
   (your folder and your file name).
4. **Run it** and compare your numbers with **WHAT YOU SHOULD SEE** at the bottom of the script.
   If a number is different, stop and check before going on.

> Copy the code from these files rather than typing it from the slides.
> Small things, like `""` (two quote marks with nothing between them), are easy to mistype.

| Software | File ends in | How to run |
|---|---|---|
| SPSS | `.sps` | File → Open → Syntax, select the lines, click the green Run arrow |
| Stata | `.do` | File → Open, then click Do |
| R | `.R` | Open in RStudio, then Source |
| Python | `.py` | Open in your editor, then Run |

**Install once:** R: `install.packages("readxl")` · Python: `pip install pandas numpy openpyxl` · SPSS and Stata: nothing extra.

---

## The Runs

### Season 1 · Get your data ready

| Run | Date | Topic | Code | Slides |
|---|---|---|---|---|
| 01 | Thu 19 Nov 2026 | Numbering | [run-01-numbering](season-1-get-your-data-ready/run-01-numbering) | [PDF](slides/Run_01_Numbering.pdf) |
| 02 | Thu 26 Nov 2026 | Bring data in | [run-02-bring-data-in](season-1-get-your-data-ready/run-02-bring-data-in) | [PDF](slides/Run_02_Bring_Data_In.pdf) |
| 03 | Thu 3 Dec 2026 | Rename and label | coming soon | |
| 04 | Thu 10 Dec 2026 | What is missing? | coming soon | |
| 05 | Thu 17 Dec 2026 | Messy entries | coming soon | |

---

## Tested or not yet tested?

- **R and Python:** tested on the practice data (R 4.3.3 with readxl 1.4.3; Python 3.13 with pandas 3.0.5).
- **SPSS and Stata:** written from the standard commands and **being checked**.
- "Same answer in all four tools" is only claimed once all four have been run and match.

**Found a problem?** Open an [Issue](../../issues) with the Run number, the line, and the message or number you got.

---

## The practice data

`data/campus_wellbeing_raw` (.xlsx, .csv, .sav, .dta): the Campus Wellbeing Survey,
600 made-up students and 99 variables. It is **deliberately messy**, so every Run has something to fix.
See [`data/README.md`](data/README.md).

Do not put real participant data in this repository.
