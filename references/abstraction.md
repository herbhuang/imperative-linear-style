# When to use abstraction

Keep the study's analysis as direct commands in its single file or ordered stage files. An abstraction must improve reading the current analysis or satisfy a required callback interface.

Search the project and official package documentation first. Use a suitable package implementation before writing a helper. Assess existing custom helpers by the same rules as new ones; prior use is not an exemption.

## Functions

Allow custom functions only in these two cases:

| Case | Decision |
| --- | --- |
| Required callback | Use an existing callable first. Define the missing operation only when the chosen API requires executable logic, such as an objective, derivative, or worker callback |
| Repeated nontrivial calculation | Define the calculation once when it has multiple actual uses and repeating its custom logic would make the analysis harder to read |

An API that requires a callable makes a callable necessary; it does not require creating one if a suitable callable exists. A formula name, multiple call sites, or a long block alone does not justify a function. Assign a one-use scientific expression or model formula to a nearby value. Keep simple reads, transformations, fits, and exports as direct calls.

Give an allowed function explicit inputs and an output. Keep it near its first use in the relevant study script. Keep data preparation, model formulas, estimation options, and output commands visible in execution order. A function must not conceal those choices in defaults or configuration lookups.

Use a separate callback module or a process entry-point guard only when the chosen execution tool requires it. Confine the structure to the callback and launch boundary. Keep other analysis commands in their visible execution sequence. Read the relevant language reference for execution requirements.

Two uses of a complex custom calculation can justify a function; several trivial package calls cannot. Use direct calls for distinct model formulas and robustness analyses. Prefer package implementations for performance-sensitive work. Compilation alone is not an additional exception to the two function cases.

During authorized restructuring, inline trivial forwarding helpers and move hidden analysis choices back to their steps. Keep a qualifying calculation only when its call is clearer than its expanded body. An existing helper directory is not a reason to retain a detour.

## Wrappers and adapters

A **wrapper** calls an existing implementation through another interface. Apply the function rule to wrappers too. Allow a thin adapter only when a required callback interface cannot be satisfied through existing options or callables.

Required callback cases include:

- The callback must accept arguments in a different order.
- The callback must return a format that the existing implementation does not return.

Keep the adapter limited to that conversion and call. Keep task choices in visible arguments. Perform one-use conversions between ordinary calls inline. A wrapper that only renames a package operation adds a detour; call the package directly. A repeated conversion alone does not qualify as a nontrivial calculation.

If the required callback must implement a class interface, provide only its required methods. Keep that interface at the callback boundary and the analysis at script level.

Choose an existing callable, argument-binding facility, or conversion function before writing an adapter. Generic model factories and trivial forwarding wrappers remain out of scope; show each model call directly.

## Loops

Use a loop when the task contains actual repeated work:

- Apply the same operation to a supplied homogeneous collection of files or batch inputs.
- Repeat a custom simulation or sampling step for the requested iterations.
- Update a state that the next iteration consumes.
- Continue a custom calculation until its specified stopping condition.

Prefer an existing bulk operation for arithmetic across the rows of one variable, grouped summaries, or standard iterative algorithms. Use a visible `for` loop for a known collection. Use `while` for a stated stopping condition.

An explicit loop is needed when the task requires repeated or sequential custom work and no suitable library operation expresses it. Choose a loop because it clarifies the task, not because it reduces every repeated line.

Keep the collection, varying arguments, and outputs visible. Related transformations may share a block, pipeline, or call, with each named expression readable. Keep independently meaningful selection rules and analysis variants distinguishable. Use explicit steps when a loop would hide differences the reader needs to inspect.

## Error handling

Use error handling only when all three conditions hold:

1. The failure is a known part of the task or external interface.
2. The required response is defined.
3. The library does not already provide that response.

Examples:

| Required behavior | Appropriate handling |
| --- | --- |
| A specified batch continues after a recognized nonconvergence condition | Retain the failed item's status, then continue to the next item |
| An external service requires retry after a known transient response | Use its retry support; otherwise implement the specified bounded retry |
| A required interface must translate one specific error type | Catch that condition and translate it at the boundary |

Catch the narrow condition around the relevant call. Keep unexpected errors visible. If an API exposes only a broad error class, distinguish its documented condition and rethrow the rest.

If the chosen interface returns an error object instead of stopping, inspect that result at the next step and perform the specified response. Keep the failure visible; do not discard it to continue the analysis.

Do not use error handling to turn a missing input into an empty table, change the chosen method, fill in a result, or skip a failed item without the required status. Ordinary loading and estimation errors should stop execution.

Keep the handler short. Record only the outcome the task needs; put explanation and interpretation in chat or notes.

## Warnings

Warnings stay visible by default. A warning is not permission to catch an error, substitute a result, or switch methods.

Suppress only an identified warning with a specific justification and checks for its affected condition. Run those checks before accepting the suppressed result. Record the justification and findings in chat or notes; put checking statements in a separate block. Limit suppression to that warning and the relevant call. If unrelated warnings would also be hidden, leave warnings visible.

Use the same rule for console runs, notebook cells, and rendered report chunks. Avoid global warning filters and blanket chunk options. See [R layout](r.md) and [Python layout](python.md) for language guidance.

## Cleanup

Use a library's resource-management facility when an opened resource needs guaranteed release. Keep acquisition, use, and release together at the resource boundary.

Use an explicit cleanup mechanism when the task requires release on success and failure and no suitable resource manager exists. Release the resource while keeping unexpected errors visible.

Language syntax and examples belong in the [R](r.md), [Python](python.md), and [Julia](julia.md) references.

## Apply the rule

Before adding a custom function, identify its required callback interface or repeated nontrivial calculation and its readability benefit. For a loop, handler, or cleanup construct, identify the required repetition, recovery, or resource release. If the relevant condition does not apply, write direct operations at script level.

Explain a non-obvious choice in chat or notes. Keep the script focused on the operation.
