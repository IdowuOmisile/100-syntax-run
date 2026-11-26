* ================================================================.
* THE 100 SYNTAX RUN . Run 01 . Numbering . SPSS.
* by Dr. Idowu Omisile . Select. Run. Wonder.
* Status: being checked in SPSS. If a line fails, open an Issue on GitHub
* with the line and the error message.
* ================================================================.

* ---- NAMES: change only these two lines ----.
* Put the folder that holds your data file between the quotes.
CD 'C:\SyntaxRun'.
GET FILE='campus_wellbeing_raw.sav'.
DATASET NAME raw WINDOW=FRONT.

* ---- 1 OF 5 . HERO: number every respondent (1, 2, 3 ...) ----.
* Your own id column is left alone. The new column is called serial.
COMPUTE serial = $CASENUM.
EXECUTE.
LIST id serial /CASES=FROM 1 TO 5.

* ---- 2 OF 5: IDs like ID001, ID002 ----.
* Three digits cover up to 999 people. For bigger files change N3 to N4.
STRING serial_id (A8).
COMPUTE serial_id = CONCAT("ID", STRING(serial, N3)).
EXECUTE.
LIST serial serial_id /CASES=FROM 1 TO 5.

* ---- 3 OF 5: number inside each group ----.
* SPSS must sort by group first. The last line puts the rows back in order.
SORT CASES BY group serial.
COMPUTE serial_in_group = 1.
IF (group = LAG(group)) serial_in_group = LAG(serial_in_group) + 1.
EXECUTE.
SORT CASES BY serial.
MEANS TABLES=serial_in_group BY group /CELLS=COUNT MAX.

* ---- 4 OF 5: number the repeats of the same ID ----.
* id_entry = 1st, 2nd entry of this person. id_n = how many times the ID appears.
SORT CASES BY id serial.
COMPUTE id_entry = 1.
IF (id = LAG(id)) id_entry = LAG(id_entry) + 1.
AGGREGATE /OUTFILE=* MODE=ADDVARIABLES /BREAK=id /id_n=N.
SORT CASES BY serial.
FREQUENCIES VARIABLES=id_n id_entry.

* ---- 5 OF 5: random order numbers ----.
* The seed makes your result repeatable. The four tools give different
* random numbers, which is normal.
SET SEED=2026.
COMPUTE random_no = RV.UNIFORM(0,1).
RANK VARIABLES=random_no (A) /RANK INTO random_order.
DESCRIPTIVES VARIABLES=random_order /STATISTICS=MIN MAX.

* ---- WHAT YOU SHOULD SEE (practice data) ----.
* Rows numbered: 600. Last serial: 600. Last serial_id: ID600.
* People in group 1: 163 (largest serial_in_group 163). Group 4: 134.
* Rows with id_n above 1: 12 (6 IDs entered twice).
* random_order runs from 1 to 600.
