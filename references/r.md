# R layout

Apply the [shared conventions](conventions.md) to naming, files, and blocks. This reference translates those principles into R. Prefer tidyverse style for data cleaning and manipulation, and put library calls near the top.

Search project code and official package documentation before adding a helper. Prefer direct `dplyr` and `tidyr` verbs for manipulation, `readr` for table input/output, and `stringr` or `forcats` where their operations fit. Use base R for simple expressions or task requirements. Review existing helpers by the same rules as new ones.

## Direct calls

Keep a simple call on one line.

```r
df <- readr::read_csv("[raw]/input.csv")
df <- dplyr::rename(df, new_name = old_name)
readr::write_csv(df, "[derive]/renamed.csv")
```

## Pipelines

Keep related transformations in one pipe, with each verb on its own line. A `mutate()` call may contain several related named expressions, each on its own line. Create a new block or pipe when the purpose changes; a new variable does not require another dataset assignment.

```r
df <- df %>%
  rename(new_name = old_name) %>%
  select(id, new_name) %>%
  arrange(id)
```

Use the project's pipe style.

For example, keep ethnicity cleanup and recoding together. This illustrative task trims whitespace, relabels two supplied codes, and retains other values:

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

Related expressions can also share a call. This example uses the study's supplied item names and scale bounds:

```r
# --- Reverse items ---
df <- df %>%
  mutate(
    item_2 = scale_min + scale_max - item_2,
    item_5 = scale_min + scale_max - item_5
  )
```

Keep each exclusion rule as its own `filter()` step; successive filters may share one pipeline. Put listwise deletion in its own block. Keep requested diagnostics separate from these transformations.

See the official [mutate documentation](https://dplyr.tidyverse.org/reference/mutate.html) for named expressions, [case_when documentation](https://dplyr.tidyverse.org/reference/case-and-replace-when.html) for recoding, and [stringr documentation](https://stringr.tidyverse.org/reference/str_trim.html) for whitespace operations.

## Models

Call the chosen estimator directly. Write its formula inline or assign it beside the fit. This fragment illustrates placement; use the task's actual formula and estimation options.

```r
model_formula <- outcome ~ predictor + covariate
m1 <- lm(model_formula, data = df)
```

Keep selected options in the estimator call, not in a factory or hidden defaults. Keep output commands after the fit and requested calculations. Give each distinct robustness analysis its own labeled block.

## Functions and control flow

Define a custom function only for a required callback or a repeated nontrivial calculation that clearly improves readability. Prefer an existing function when it fits an `lapply()` or `vapply()` call. A one-use formula belongs in an assignment; a one-use conversion belongs inline.

Use a short `for` loop for homogeneous batches or required custom iterations. Keep the inputs and collected results visible. Keep component-specific recodes and item expressions visible in their blocks or pipelines, exclusion rules in separate filter steps, and distinct robustness models in separate blocks.

Use `tryCatch()` for specified recovery from a known condition. A `try()` call returns a `try-error` object on failure; use it only when the task requires that result and the next step inspects it. Keep the failure visible instead of discarding it with `silent = TRUE`. See [abstraction decisions](abstraction.md) for the shared conditions, and R's documentation for [try](https://stat.ethz.ch/R-manual/R-devel/library/base/html/try.html) and [condition handling](https://stat.ethz.ch/R-manual/R-devel/library/base/html/conditions.html).

## Warnings

Leave warnings visible, including during report rendering. Do not add global `options(warn = -1)`, blanket `suppressWarnings()`, or chunk-wide `warning = FALSE` to make output quiet. Keep normal warning output instead.

Suppress only an identified warning after documenting its specific justification and checking the affected condition. Put the justification and check results in chat or notes. Limit handling to the relevant call and condition; if unrelated warnings would also be hidden, retain warning output. Keep any checking code in a separate labeled block. See R's [warning documentation](https://stat.ethz.ch/R-manual/R-devel/library/base/html/warning.html) for the available mechanisms.

## Checks and comments

Put requested diagnostics in a check block.

```r
# --- Check missingness ---
colSums(is.na(df))
```

Keep explanatory prose in chat or a separate file. Use a brief local comment when it helps read a step.

Read the final study analysis in execution order and run the numerical checks. For a style-only edit, compare outputs with the previous analysis. Matching results alone do not establish structural compliance.

See [layout.R](../examples/layout.R) for a short script. Paths and identifiers are examples.
