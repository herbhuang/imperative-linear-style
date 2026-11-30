# Julia layout

Apply the [shared conventions](conventions.md) to naming, files, and blocks. This reference translates those principles into Julia. Use the project's libraries and keep analysis calls at script level.

Search project code and official package documentation before writing a helper. Prefer existing DataFrames or numerical-library operations for standard work.

## Direct calls

Keep a simple call on one line.

```julia
df = CSV.read("[raw]/input.csv", DataFrame)
rename!(df, :old_name => :new_name)
CSV.write("[derive]/renamed.csv", df)
```

## Pipelines

Break an `@chain` block at each verb. Keep related demographic transformations together in a block or chain, with each variable's expression visible. Related item expressions may share a transformation call. Apply each exclusion rule in its own filtering step. Use broadcasting across rows within one component.

```julia
df = @chain df begin
    rename(:old_name => :new_name)
    select(:id, :new_name)
    sort(:id)
end
```

Use direct assignments when they read more clearly.

## Models and numerical work

Call the chosen estimator directly. Write the formula inline or assign it beside the fit. This fragment illustrates placement; use the task's actual formula and options.

```julia
model_formula = @formula(outcome ~ predictor + covariate)
m1 = lm(model_formula, df)
```

Show selected estimation options at the call and output commands after the fit and requested calculations. Give each distinct robustness analysis its own labeled block. Prefer package implementations for numerical work.

## Functions and control flow

Use a custom function only for a required callback or a repeated nontrivial calculation that clearly improves readability. Keep allowed functions near their first use. A named expression or possible performance gain alone does not create a further exception.

Use short loops for homogeneous batches or custom iterations. Prefer broadcasting and package operations for arithmetic across one column. Keep demographic recodes, reverse-coded items, exclusion rules, and distinct robustness analyses explicit.

Use `try`/`catch` for specified recovery from a known condition. Use a resource API's `do` block when it supplies cleanup. See [abstraction decisions](abstraction.md) for the shared conditions and [Julia's do-block documentation](https://docs.julialang.org/en/v1/manual/functions/#Do-Block-Syntax-for-Function-Arguments) for syntax.

## Warnings

Keep warnings visible. Suppress only an identified warning after documenting the reason and checking its affected condition. Scope suppression to that condition and call; retain warning output if the mechanism would also hide unrelated warnings. Keep justifications and findings in chat or notes and checking code in a labeled block.

## Checks and comments

Put requested diagnostics in a check block.

```julia
# --- Check missingness ---
describe(df, :nmissing)
```

Keep explanatory prose in chat or a separate file. Use a brief local comment when it helps read a step.

Review the final study script's structure and numerical outputs. Compare outputs with the previous analysis for a style-only revision. Matching results alone do not establish structural compliance.

See [layout.jl](../examples/layout.jl) for a short script. Paths and identifiers are examples.
