# Run 01 · Numbering

**My numbering keeps going wrong.** You type 1, 2, 3 down a column, then sort or delete a row, and the numbers break.
Numbers made by a command come from the row's position, so they stay right.

| File | Software |
|---|---|
| `run01_numbering.sps` | SPSS (opens `campus_wellbeing_raw.sav`) |
| `run01_numbering.do` | Stata (opens `campus_wellbeing_raw.dta`) |
| `run01_numbering.R` | R (opens `campus_wellbeing_raw.xlsx`) |
| `run01_numbering.py` | Python (opens `campus_wellbeing_raw.xlsx`) |

Five tricks: number every respondent · IDs like ID001 · number inside each group · number the repeats of the same ID · random order numbers.

## What you should see

| Check | Number | SPSS | Stata | R | Python |
|---|---|---|---|---|---|
| Rows numbered | 600 | checking | checking | ✓ | ✓ |
| Last serial_id | ID600 | checking | checking | ✓ | ✓ |
| People in group 1 | 163 | checking | checking | ✓ | ✓ |
| People in group 4 | 134 | checking | checking | ✓ | ✓ |
| Rows with an ID entered twice | 12 | checking | checking | ✓ | ✓ |
| random_order runs from | 1 to 600 | checking | checking | ✓ | ✓ |

The four tools give different random numbers, even with the same seed. That is normal.

Slides: [Run_01_Numbering.pdf](../../slides/Run_01_Numbering.pdf)
