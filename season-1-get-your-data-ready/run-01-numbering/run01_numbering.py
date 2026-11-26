# ================================================================
# THE 100 SYNTAX RUN . Run 01 . Numbering . Python
# by Dr. Idowu Omisile . Select. Run. Wonder.
# Tested: Python 3 with pandas, on the practice data.
# Install once: pip install pandas numpy openpyxl
# ================================================================
import os
import pandas as pd
import numpy as np

# ---- NAMES: change only these two lines ----
os.chdir("C:/SyntaxRun")
DATA_FILE = "campus_wellbeing_raw.xlsx"

# ---- LOAD ----
df = pd.read_excel(DATA_FILE)

# ---- 1 OF 5 . HERO: number every respondent (1, 2, 3 ...) ----
df["serial"] = range(1, len(df) + 1)
print(df[["id", "serial"]].head())

# ---- 2 OF 5: IDs like ID001, ID002 ----
df["serial_id"] = "ID" + df["serial"].astype(str).str.zfill(3)   # zfill(4) for bigger files
print(df[["serial", "serial_id"]].tail(1))

# ---- 3 OF 5: number inside each group ----
df["serial_in_group"] = df.groupby("group").cumcount() + 1
print(df.groupby("group")["serial_in_group"].max())

# ---- 4 OF 5: number the repeats of the same ID ----
df["id_entry"] = df.groupby("id").cumcount() + 1
df["id_n"] = df.groupby("id")["id"].transform("size")
print(df["id_n"].value_counts())

# ---- 5 OF 5: random order numbers ----
df = df.copy()   # tidies pandas memory (avoids a harmless warning)
df["random_order"] = np.random.default_rng(2026).permutation(len(df)) + 1
print(df["random_order"].min(), df["random_order"].max())

# ---- WHAT YOU SHOULD SEE (practice data) ----
# Rows numbered: 600. Last serial_id: ID600.
# People in group 1: 163. Group 4: 134.
# Rows with id_n above 1: 12 (6 IDs entered twice).
# random_order runs from 1 to 600.
