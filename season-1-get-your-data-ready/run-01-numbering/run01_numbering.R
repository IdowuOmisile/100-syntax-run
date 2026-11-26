# ================================================================
# THE 100 SYNTAX RUN . Run 01 . Numbering . R
# by Dr. Idowu Omisile . Select. Run. Wonder.
# Tested: R 4.3.3, readxl 1.4.3, on the practice data.
# Install once: install.packages("readxl")
# ================================================================

# ---- NAMES: change only these two lines ----
setwd("C:/SyntaxRun")
data_file <- "campus_wellbeing_raw.xlsx"

# ---- LOAD ----
library(readxl)
df <- as.data.frame(read_excel(data_file, trim_ws = FALSE))

# ---- 1 OF 5 . HERO: number every respondent (1, 2, 3 ...) ----
df$serial <- seq_len(nrow(df))
head(df[c("id", "serial")], 5)

# ---- 2 OF 5: IDs like ID001, ID002 ----
df$serial_id <- sprintf("ID%03d", df$serial)   # for bigger files use %04d
tail(df[c("serial", "serial_id")], 1)

# ---- 3 OF 5: number inside each group ----
df$serial_in_group <- ave(df$serial, df$group, FUN = seq_along)
tapply(df$serial_in_group, df$group, max)

# ---- 4 OF 5: number the repeats of the same ID ----
df$id_entry <- ave(df$serial, df$id, FUN = seq_along)
df$id_n <- ave(df$serial, df$id, FUN = length)
table(df$id_n)

# ---- 5 OF 5: random order numbers ----
set.seed(2026)
df$random_order <- sample(nrow(df))
range(df$random_order)

# ---- WHAT YOU SHOULD SEE (practice data) ----
# Rows numbered: 600. Last serial_id: ID600.
# People in group 1: 163. Group 4: 134.
# Rows with id_n above 1: 12 (6 IDs entered twice).
# random_order runs from 1 to 600.
