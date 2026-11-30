# Layout examples

These short scripts illustrate the same task in [Python](layout.py), [R](layout.R), and [Julia](layout.jl).

Example task: read a table, rename `value` to `score`, retain the ID and score columns, and save the result.

`[raw]/` and `[derive]/` are path placeholders. File, column, and object names are examples. Replace them with the project's names.

Read the examples for direct calls, step labels, and spacing. Choose operations and stage order from the actual task.

The example filenames identify languages for this guide. Apply the [shared naming and organization conventions](../references/conventions.md) to actual study files. Each example illustrates a principle through one task; choose the scientific operations from the user's study.

[Comparisons](bad_vs_good.md) show direct calls, coherent blocks and pipelines, separate exclusion steps, explicit model variants, a short batch loop, brief comments, and separate checks. The R examples prefer tidyverse data manipulation. [Abstraction decisions](../references/abstraction.md) define the limited cases for custom functions and error handling.
