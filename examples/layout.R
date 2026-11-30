library(dplyr)
library(readr)

# --- Load ---
df <- read_csv("[raw]/input.csv")

# --- Prepare columns ---
df <- df %>%
  rename(score = value) %>%
  select(id, score)

# --- Save ---
write_csv(df, "[derive]/selected.csv")
