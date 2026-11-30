# Imperative linear style

**Linear:** reading order follows execution order. Keep operations, their inputs, and intermediate results near their use.

**Imperative:** express the analysis through direct commands, library calls, and assignments. Keep preparation, formulas, estimation options, and output commands visible where they run.

**Cohesive:** keep operations that complete one task together. Start another block, pipeline, or file when its purpose changes and the boundary helps the reader.

## Names and organization

- Use the study's terminology consistently. Name objects for their contents and operations for their action and subject.
- Distinguish objects by meaningful differences, such as their population, time point, unit, or analysis role. Reuse a working name while its role continues; keep separate names when both results are needed.
- Group multi-study projects by manuscript study. Keep a simple study in `[studyID].[ext]` or one linear notebook/report.
- For several files, name stages by operation in execution order: `01.[verb].[ext]`, `02.[verb].[ext]`, and so on. Keep stages within the study folder; split where navigation or independent execution benefits.
- Arrange blocks and chunks by the same dependencies. Use short action headings. Keep related expressions together in readable calls or pipelines, with each rule visible.
- Keep scratch and superseded scripts outside the active analysis directory and execution path. Make the active file or stage sequence clear.
- During reformatting or restructuring, prepare replacements for confusing names and list affected references. Ask whether to update those references unless already authorized, then apply approved changes together. Ordinary analysis edits use current paths unless restructuring is part of the task.
- Treat bracketed names and paths as role placeholders, not required identifiers or a folder template.

## Calls and abstraction

- Search project code, dependencies, and official documentation. Confirm version support and use suitable package operations before custom code. Reuse a resolved API without repeating the same search.
- Keep one-use reads, transformations, fits, and exports at script level. Show formulas and selected options beside their calls.
- Allow custom functions only for required callbacks or repeated nontrivial calculations that clearly improve readability. Keep explicit inputs and output, with the definition near its first use.
- Allow a thin adapter only for a required callback interface that existing options cannot satisfy. Keep ordinary conversions inline.
- Use loops for homogeneous batches or required custom iteration. Keep component-specific choices visible in their own expressions or steps.
- Use error handling only for a known failure with a specified response that the library does not provide. Use package resource-management facilities when cleanup is required.
- Assess existing helpers by the same rules as new functions. Keep API-required modules, interfaces, or process guards at their execution boundary.

Reject **overengineering**: hypothetical reuse, generic model factories, configuration frameworks, and trivial forwarding wrappers. Use direct steps and simple values instead.

Reject **defensive programming** around ordinary calls: speculative guards, catch-all recovery, hidden defaults, and substitute results. Let unexpected errors stop execution; keep task-specific checks in a labeled block.

## Presentation and review

- Keep simple calls on one line; break pipelines at verbs and multi-part calls at meaningful expressions.
- Keep each block focused on one task. Group related transformations while keeping independently meaningful rules and analysis variants distinguishable.
- Limit a local comment to one phrase or one short sentence after a step. Put explanations and justifications in chat or notes.
- Keep warnings visible. Suppression requires an identified condition, documented justification, and checks for that condition. Limit it to the relevant warning and call.
- Preserve the study's methods during style edits. Require structural review and numerical checks; matching results alone does not establish compliance. Report both outcomes and any execution limits. Documentation-only edits need a consistency review.

Full guide: [SKILL.md](SKILL.md). Details: [conventions](references/conventions.md) and [abstraction decisions](references/abstraction.md). Read the relevant language reference linked from the full guide for syntax and ecosystem preferences. Update these links when copying the instructions.
