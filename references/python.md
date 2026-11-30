# Python layout

Apply the [shared conventions](conventions.md) to naming, files, and blocks. This reference translates those principles into Python. Use the project's libraries and put imports and simple path variables near the top.

Search project code and official package documentation before adding a helper. Prefer a direct pandas or NumPy operation when it supplies the requested behavior.

## Direct calls

Keep a simple call on one line.

```python
df = pd.read_csv("[raw]/input.csv")
df = df.rename(columns={"old_name": "new_name"})
df.to_csv("[derive]/renamed.csv", index=False)
```

## Pipelines

Break a chain at each verb. Keep related demographic cleaning together in one block or readable chain, with each variable's expression visible. Related assignments may share a package call when their dependencies remain clear. Apply each exclusion rule with its own selection step. Vectorize across rows within a component.

```python
df = (
    df.rename(columns={"old_name": "new_name"})
    .sort_values("id")
    .reset_index(drop=True)
)
```

Use a named intermediate object when it makes a step easier to read.

## Models

Call the chosen estimator directly. Write its formula inline or assign it beside the fit. This fragment illustrates placement; use the task's actual formula and estimation options.

```python
model_formula = "outcome ~ predictor + covariate"
m1 = smf.ols(model_formula, data=df).fit()
```

Keep selected options in the estimator call and output commands after the fit and requested calculations. Give each distinct robustness analysis its own labeled block with its changed formula or options visible.

## Functions and control flow

Use a custom function only for a required callback or a repeated nontrivial calculation that clearly improves readability. The same rule applies to `lambda`. Keep an allowed local function near its first use. Use a separate worker module or process guard only when the chosen callback interface requires it; see the [multiprocessing documentation](https://docs.python.org/3/library/multiprocessing.html).

Use `for` for a homogeneous batch and `while` for a specified stopping condition. Prefer package operations for arithmetic across one column. Keep named recodes, reverse-coded items, exclusions, and distinct robustness analyses as separate steps.

Use `try/except` for specified recovery from a known condition. Use `with` for a resource that supports context management. See [abstraction decisions](abstraction.md) for the shared conditions and [Python's cleanup guidance](https://docs.python.org/3/tutorial/errors.html) for syntax.

## Warnings

Keep warnings visible in script and notebook output. Use normal warning behavior instead of global ignore filters. Suppression requires an identified warning, a documented justification, and checks for the affected condition.

If those conditions hold, scope the filter to the relevant call and identified warning, restoring normal handling afterward. Keep warnings visible if the filter would also hide unrelated conditions. Put justification and findings in chat or notes and checking code in a labeled block.

## Checks and comments

Put requested diagnostics in a check block.

```python
# --- Check missingness ---
print(df.isna().sum())
```

Keep explanatory prose in chat or a separate file. Use a brief local comment when it helps read a step.

Review the final study script's structure and run numerical checks. Compare outputs with the previous analysis for a style-only revision. Report execution limits; matching outputs do not excuse structural violations.

See [layout.py](../examples/layout.py) for a short script. Paths and identifiers are examples.
