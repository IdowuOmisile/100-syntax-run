# Run 02 · Bring data in

**My Excel file opened fine. The average came out blank.** Some numbers arrive as text.
They look the same on screen, but your software cannot add or average them.

| File | Software |
|---|---|
| `run02_bring_data_in.sps` | SPSS |
| `run02_bring_data_in.do` | Stata |
| `run02_bring_data_in.R` | R |
| `run02_bring_data_in.py` | Python |

All four open `campus_wellbeing_raw.xlsx`.

Four steps: open the file and see every variable · find numbers stored as text · turn them into real numbers, and count any that fail · save a copy.

> **Careful:** in `REPLACE(income, ",", "")` the last `""` is two quote marks with **nothing** between them.
> A space there turns 47,000 into "47 000", and every value fails.

## What you should see

| Check | Number | SPSS | Stata | R | Python |
|---|---|---|---|---|---|
| Rows | 600 | checking | checking | ✓ | ✓ |
| Variables | 99 | checking | checking | ✓ | ✓ |
| Text variables (id, income, smoker) | 3 | checking | checking | ✓ | ✓ |
| Income values that failed | 0 | checking | checking | ✓ | ✓ |
| Mean income (naira) | 45,003.3 | checking | checking | ✓ | ✓ |
| Smallest income | 10,000 | checking | checking | ✓ | ✓ |
| Largest income | 165,000 | checking | checking | ✓ | ✓ |

Slides: [Run_02_Bring_Data_In.pdf](../../slides/Run_02_Bring_Data_In.pdf)
