# ================================================================
# THE 100 SYNTAX RUN . Run 02 . Bring data in . Python
# by Dr. Idowu Omisile . Select. Run. Wonder.
# Tested: Python 3 with pandas, on the practice data.
# Install once: pip install pandas openpyxl
# ================================================================
import os
import pandas as pd

# ---- NAMES: change only these two lines ----
os.chdir("C:/SyntaxRun")
DATA_FILE = "campus_wellbeing_raw.xlsx"

# ---- 1 OF 4 . HERO: open the file and see every variable ----
df = pd.read_excel(DATA_FILE)
print(df.shape)
df.info()

# ---- 2 OF 4: find numbers stored as text ----
print([c for c in df.columns if pd.api.types.is_string_dtype(df[c])])

# ---- 3 OF 4: turn text into real numbers, and count any that fail ----
# CAREFUL: "" is two quote marks with NOTHING between them.
df["income_num"] = pd.to_numeric(df["income"].str.replace(",", ""), errors="coerce")
print("Values that failed:", (df["income_num"].isna() & df["income"].notna()).sum())
print(df["income_num"].describe())

# ---- 4 OF 4: save a copy. Never touch the raw file ----
df.to_csv("campus_wellbeing_clean.csv", index=False)

# ---- WHAT YOU SHOULD SEE (practice data) ----
# Rows: 600. Variables: 99.
# Text variables: 3 (id, income, smoker).
# Values that failed: 0.
# Mean income: 45,003.3. Smallest: 10,000. Largest: 165,000.
