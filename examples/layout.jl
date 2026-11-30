using CSV, DataFrames

# --- Load ---
df = CSV.read("[raw]/input.csv", DataFrame)

# --- Rename ---
rename!(df, :value => :score)

# --- Select ---
df = select(df, :id, :score)

# --- Save ---
CSV.write("[derive]/selected.csv", df)
