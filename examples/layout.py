import pandas as pd

# --- Load ---
df = pd.read_csv("[raw]/input.csv")

# --- Rename ---
df = df.rename(columns={"value": "score"})

# --- Select ---
df = df[["id", "score"]]

# --- Save ---
df.to_csv("[derive]/selected.csv", index=False)
