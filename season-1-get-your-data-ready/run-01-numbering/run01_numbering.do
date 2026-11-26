* ================================================================
* THE 100 SYNTAX RUN . Run 01 . Numbering . Stata
* by Dr. Idowu Omisile . Select. Run. Wonder.
* Status: being checked in Stata. If a line fails, open an Issue on GitHub
* with the line and the error message.
* ================================================================

* ---- NAMES: change only these two lines ----
cd "C:/SyntaxRun"
use "campus_wellbeing_raw.dta", clear

* ---- 1 OF 5 . HERO: number every respondent (1, 2, 3 ...) ----
gen serial = _n
list id serial in 1/5

* ---- 2 OF 5: IDs like ID001, ID002 ----
* For bigger files change %03.0f to %04.0f
gen str8 serial_id = "ID" + string(serial, "%03.0f")
list serial serial_id in 1/5

* ---- 3 OF 5: number inside each group ----
bysort group (serial): gen serial_in_group = _n
sort serial
tabstat serial_in_group, by(group) statistics(n max)

* ---- 4 OF 5: number the repeats of the same ID ----
bysort id (serial): gen id_entry = _n
bysort id: gen id_n = _N
sort serial
tab id_n

* ---- 5 OF 5: random order numbers ----
sort serial
set seed 2026
gen random_no = runiform()
egen random_order = rank(random_no)
summarize random_order

* ---- WHAT YOU SHOULD SEE (practice data) ----
* Rows numbered: 600. Last serial_id: ID600.
* People in group 1: 163. Group 4: 134.
* Rows with id_n above 1: 12 (6 IDs entered twice).
* random_order runs from 1 to 600.
