* ================================================================
* THE 100 SYNTAX RUN . Run 02 . Bring data in . Stata
* by Dr. Idowu Omisile . Select. Run. Wonder.
* Status: being checked in Stata. If a line fails, open an Issue on GitHub
* with the line and the error message.
* ================================================================

* ---- NAMES: change only these two lines ----
cd "C:/SyntaxRun"
import excel using "campus_wellbeing_raw.xlsx", firstrow clear

* ---- 1 OF 4 . HERO: open the file and see every variable ----
describe, short
describe

* ---- 2 OF 4: find numbers stored as text ----
ds, has(type string)

* ---- 3 OF 4: turn text into real numbers ----
* destring stops with an error if any value is not a number,
* so nothing is lost quietly. Your income column is kept.
destring income, gen(income_num) ignore(",")
count if income != "" & income_num == .
summarize income_num

* ---- 4 OF 4: save a copy. Never touch the raw file ----
save "campus_wellbeing_clean.dta", replace

* ---- WHAT YOU SHOULD SEE (practice data) ----
* Rows: 600. Variables: 99.
* Text variables: 3 (id, income, smoker).
* Values that failed: 0.
* Mean income: 45,003.3. Smallest: 10,000. Largest: 165,000.
