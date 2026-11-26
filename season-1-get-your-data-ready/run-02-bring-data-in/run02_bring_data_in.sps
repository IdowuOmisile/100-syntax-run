* ================================================================.
* THE 100 SYNTAX RUN . Run 02 . Bring data in . SPSS.
* by Dr. Idowu Omisile . Select. Run. Wonder.
* Status: being checked in SPSS. If a line fails, open an Issue on GitHub
* with the line and the error message.
* ================================================================.

* ---- NAMES: change only these two lines ----.
* Put the folder that holds your data file between the quotes.
CD 'C:\SyntaxRun'.
GET DATA /TYPE=XLSX /FILE='campus_wellbeing_raw.xlsx'
  /SHEET=NAME 'Sheet1' /READNAMES=ON.
DATASET NAME raw WINDOW=FRONT.

* ---- 1 OF 4 . HERO: open the file and see every variable ----.
DISPLAY DICTIONARY.
SHOW N.

* ---- 2 OF 4: find numbers stored as text ----.
* In the output, a format that starts with A means text.
* id and smoker should be text. income should not: it holds values like 47,000.
DISPLAY DICTIONARY /VARIABLES=id income smoker.

* ---- 3 OF 4: turn text into real numbers, and count any that fail ----.
* CAREFUL: "" below is two quote marks with NOTHING between them.
* A space there turns 47,000 into "47 000" and every value fails.
* Your income column is kept. The new column is income_num.
COMPUTE income_num = NUMBER(REPLACE(income, ",", ""), F10.0).
COMPUTE income_fail = (income NE "" AND SYSMIS(income_num)).
EXECUTE.
FREQUENCIES VARIABLES=income_fail.
DESCRIPTIVES VARIABLES=income_num /STATISTICS=MEAN MIN MAX.

* ---- 4 OF 4: save a copy. Never touch the raw file ----.
SAVE OUTFILE='campus_wellbeing_clean.sav'.

* ---- WHAT YOU SHOULD SEE (practice data) ----.
* Rows: 600. Variables: 99 (101 after step 3, with income_num and income_fail).
* Text variables: 3 (id, income, smoker).
* income_fail: 0 for all 600 rows.
* Mean income: 45,003.3. Smallest: 10,000. Largest: 165,000.
