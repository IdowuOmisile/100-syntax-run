# Practice data: Campus Wellbeing Survey (raw)

600 made-up students, 99 variables. **No real people.** The same data in four formats:

| File | Use it in |
|---|---|
| `campus_wellbeing_raw.xlsx` | SPSS, Stata, R, Python (Run 02 onwards) |
| `campus_wellbeing_raw.sav` | SPSS |
| `campus_wellbeing_raw.dta` | Stata |
| `campus_wellbeing_raw.csv` | anything |

## Variables

| Name | Meaning |
|---|---|
| `id` | Respondent ID (text) |
| `group` | Faculty: 1 Science, 2 Arts, 3 Engineering, 4 Health |
| `sex` | 1 = male, 2 = female |
| `age` | Years |
| `dob`, `visit_date` | Dates |
| `height`, `waist`, `hip` | Centimetres |
| `weight` | Kilograms |
| `income` | Naira per month (stored as text, on purpose) |
| `smoker` | Yes / No (typed in different ways, on purpose) |
| `outcome` | A number of interest |
| `phq1`–`phq9`, `gad1`–`gad7`, `rse1`–`rse10`, `pss1`–`pss10`, `ipip1`–`ipip50` | Scale items |

## Planted problems (you will fix these in Season 1)

- 12 rows share 6 repeated IDs (594 different IDs in 600 rows)
- Age coded 99 for "no answer" in 14 rows; impossible ages (250 or 3) in 5 rows
- Weight or height coded 999 (10 and 10 rows); two heights of 17.5 cm
- Income stored as text with commas, such as 47,000
- Smoker typed 8 different ways (Yes, YES, yes, "Yes ", No, no, NO, " No")
- Real blanks in phq1, gad1 and rse1; 99 codes in some scale items

**Never edit these files.** Every Run saves its changes to a new file.
