# Style comparisons

Paths and names illustrate syntax. Adapt them to the project. Snippets assume the project's imports and the inputs named by the example.

## Name the role or operation

Replace names that only record editing history with names that explain the current analysis. These pairs illustrate the distinction; use the study's own terminology.

| Vague name | Meaningful distinction |
| --- | --- |
| `data2` | `followup_responses`, when it contains the follow-up observations |
| `results_new` | `adjusted_estimates`, when adjustment distinguishes these results |
| `02.final.[ext]` | `02.estimate_models.[ext]`, when that is the file's operation |

Keep the same working name when its role continues. Add a new name when the reader needs a distinct result or both versions remain in use. See [conventions](../references/conventions.md) for decisions at each structural level.

## Search and reuse before creation

For a requested standard operation, search the project and package documentation first. Use the existing implementation.

For example, use NumPy's mean rather than writing a custom accumulation loop:

```python
mean_value = np.mean(values)
```

Use ordinary arithmetic for a simple expression. Create a helper only for a remaining operation that meets an [abstraction case](../references/abstraction.md).

## Use direct calls

A one-use wrapper adds a detour:

```python
def load_input(path):
    return pd.read_csv(path)

df = load_input("[raw]/input.csv")
```

Write the operation in place:

```python
df = pd.read_csv("[raw]/input.csv")
```

A required callback can justify a small adapter when no existing callable fits. Keep ordinary one-use conversions inline. Repeated nontrivial calculations may use a function when that clearly improves readability; repeated simple reads do not qualify.

## Keep related transformations together

Example task: convert numeric age strings, apply the supplied demographic label maps, and reverse two named items. The values below illustrate study-supplied rules. Replace them with the task's actual mappings, items, and scale bounds.

```python
# --- Demographics ---
df["age"] = df["age"].astype(int)
df["gender"] = df["gender"].map({"G1": "label_1", "G2": "label_2"})
df["ethnicity"] = df["ethnicity"].map({"E1": "label_1", "E2": "label_2"})

# --- Reverse items ---
scale_min = 1
scale_max = 5
df["item_2"] = scale_min + scale_max - df["item_2"]
df["item_5"] = scale_min + scale_max - df["item_5"]
```

The demographic operations share one block, and the item expressions share another. Each mapping stays visible. This Python layout is one option; related assignments may also share a readable package call or chain. The [pandas mapping reference](https://pandas.pydata.org/pandas-docs/version/2.2/reference/api/pandas.Series.map.html) documents the dictionary interface used here.

For R, prefer tidyverse and keep all ethnicity-related transformations in one pipe. This illustrative task trims whitespace, relabels two supplied codes, and retains other values:

```r
# --- Recode ethnicity ---
df <- df %>%
  mutate(ethnicity = stringr::str_squish(ethnicity)) %>%
  mutate(ethnicity = case_when(
    ethnicity == "E1" ~ "label_1",
    ethnicity == "E2" ~ "label_2",
    .default = ethnicity
  ))
```

Use successive verbs within the same pipe to show the order. Related assignments may also share one `mutate()` call, with each expression on its own line. See [R layout](../references/r.md) for an example with several item expressions in one call. Start another block or pipe when the purpose changes.

## Apply exclusions in separate steps

Example task: apply four supplied pass/fail rules in order, then perform listwise deletion for the supplied model variables. The flags below are already defined by the study's rules.

Bundling the rules hides their steps:

```python
df = df.loc[df["attention_pass"] & df["manipulation_pass"] & df["rule_a_pass"] & df["rule_b_pass"]]
```

Show each rule and keep listwise deletion separate:

```python
# --- Exclusions ---
df = df.loc[df["attention_pass"]]
df = df.loc[df["manipulation_pass"]]
df = df.loc[df["rule_a_pass"]]
df = df.loc[df["rule_b_pass"]]

# --- Listwise deletion ---
model_columns = ["outcome", "predictor", "covariate"]
df = df.dropna(subset=model_columns)
```

Use the task's actual variables and rules. Put requested exclusion counts or missingness diagnostics in a check block, with any needed intermediate counts recorded at their steps.

## Keep model differences visible

Example task: fit the two supplied formulas to the same prepared data and print their requested summaries. The extra term illustrates a task-specified robustness analysis, not a recommendation to add that term.

```r
# --- Main model ---
main_formula <- outcome ~ predictor + covariate
main_model <- lm(main_formula, data = df)
summary(main_model)

# --- Robustness: additional covariate ---
robustness_formula <- outcome ~ predictor + covariate + additional_covariate
robustness_model <- lm(robustness_formula, data = df)
summary(robustness_model)
```

Write the task's selected estimation options at each call. Keep these distinct models explicit instead of passing them through a model factory. A one-use formula is a nearby assignment, not a custom function.

## Use a loop for actual repeated work

Example task: read a supplied list of files and concatenate their tables.

```python
frames = []
for path in input_paths:
    frame = pd.read_csv(path)
    frames.append(frame)
df = pd.concat(frames, ignore_index=True)
```

The collection and repeated operation are visible. A file-loader class adds no needed operation here.

## Let ordinary errors surface

Reject a fallback that replaces a failed read with empty data:

```python
try:
    df = pd.read_csv("[raw]/input.csv")
except Exception:
    df = pd.DataFrame()
```

Keep the direct call:

```python
df = pd.read_csv("[raw]/input.csv")
```

If the task requires recovery from a known condition, use a narrow handler as described in [abstraction decisions](../references/abstraction.md).

## Keep simple calls together

A simple call spread over several lines:

```python
df = pd.read_csv(
    "[raw]/input.csv",
    usecols=["id", "value"],
)
```

Keep it on one line:

```python
df = pd.read_csv("[raw]/input.csv", usecols=["id", "value"])
```

## Break pipelines at verbs

Several verbs on one line:

```r
df <- df %>% rename(score = value) %>% select(id, score) %>% arrange(id)
```

Give each verb its own line:

```r
df <- df %>%
  rename(score = value) %>%
  select(id, score) %>%
  arrange(id)
```

## Separate requested checks

Example task: remove missing outcomes and report the number of removed rows.

```python
# --- Select ---
n_before = len(df)
df = df.dropna(subset=["outcome"])

# --- Check deletion ---
print(n_before - len(df))
```

The check has its own block. Explain the result in chat or notes.

## Keep local comments short

```python
df["change"] = df["followup"] - df["baseline"]
# Positive values indicate an increase.
```

Put the rationale for a transformation in chat or a notes file.

## Review structure as well as results

A revision can produce matching estimates and still violate the skill: the models may remain hidden in helpers, the exclusions bundled, or the study scattered across legacy folders. Review the final analysis from top to bottom and fix those structural issues. Keep warnings visible; any suppression needs a specific justification and checks for the affected condition. Report structural and numerical findings in chat or notes.
