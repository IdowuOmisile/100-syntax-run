# ================================================================
# THE 100 SYNTAX RUN . Run 02 . Bring data in . R
# by Dr. Idowu Omisile . Select. Run. Wonder.
# Tested: R 4.3.3, readxl 1.4.3, on the practice data.
# Install once: install.packages("readxl")
# ================================================================

# ---- NAMES: change only these two lines ----
setwd("C:/SyntaxRun")
data_file <- "campus_wellbeing_raw.xlsx"

# ---- 1 OF 4 . HERO: open the file and see every variable ----
library(readxl)
df <- as.data.frame(read_excel(data_file, trim_ws = FALSE))
dim(df)
str(df)

# ---- 2 OF 4: find numbers stored as text ----
names(df)[sapply(df, is.character)]

# ---- 3 OF 4: turn text into real numbers, and count any that fail ----
# CAREFUL: "" is two quote marks with NOTHING between them.
df$income_num <- as.numeric(gsub(",", "", df$income))
sum(is.na(df$income_num) & !is.na(df$income))   # values that failed
summary(df$income_num)

# ---- 4 OF 4: save a copy. Never touch the raw file ----
write.csv(df, "campus_wellbeing_clean.csv", row.names = FALSE)

# ---- WHAT YOU SHOULD SEE (practice data) ----
# Rows: 600. Variables: 99.
# Text variables: 3 (id, income, smoker).
# Values that failed: 0.
# Mean income: 45,003.3. Smallest: 10,000. Largest: 165,000.
