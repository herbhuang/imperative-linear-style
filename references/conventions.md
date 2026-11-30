# Names, boundaries, and execution order

Use these conventions to decide where code belongs and what to call it. Apply the same organizing principles to scripts, notebooks, and report chunks. Language syntax belongs in the language references.

## Name for the reader

| Element | What its name should communicate |
| --- | --- |
| Object | The contents or analytic role of the value |
| Allowed custom function | The calculation or required callback it performs |
| Block or chunk | The action and subject of the task |
| File | The study it contains or the substantial operation it performs |
| Folder | The study or stable project role it groups |

Use the manuscript's terminology consistently. Preserve clear existing names. Replace vague aliases with meaningful terms during authorized restructuring.

Add qualifiers only where they distinguish objects the reader needs to keep apart. Population, time point, measurement unit, or analysis role can clarify a name. A counter or a label such as “new” does not explain a scientific difference.

Reuse the working object's name while its role continues. Introduce another name when both results remain needed or the new result has a different meaning. Put the assignment next to the operation that creates that result. Avoid chains of aliases that only rename the same object.

Use action names for headings and stage files. Let a file's name and its top-level heading describe the same operation. Follow the language's identifier syntax and keep names consistent across the project.

## Folder boundaries

Group multi-study projects by manuscript study. Keep each study's active analysis together so the reader can follow it without searching project-wide folders for each stage.

Use additional folders only for a stable role the project needs. Separate source inputs, derived data, outputs, or notes where useful; their existence does not require a prescribed folder tree. Keep scratch and superseded scripts outside the active analysis directory and execution path.

Role placeholders in guidance include `[study]/`, `[raw]/`, `[derive]/`, `[output]/`, `[notes]/`, `[scratch]/`, and `[archive]/`. Replace them with the project's chosen paths. Keep path use explicit through direct calls or simple variables.

## File boundaries

Keep a simple study in `[studyID].[ext]`, using the study identifier and the appropriate extension. One linear notebook or report may hold the same work.

For a larger analysis, split at substantial operation boundaries when separate stages improve navigation or need independent execution. A useful boundary leaves a named result that the next stage consumes. Keep short related operations together; a new output or heading alone does not require another file.

Name stage files by action in execution order: `01.[verb].[ext]`, `02.[verb].[ext]`, and so on. Expand `[verb]` into a descriptive action and subject. The prefix shows order; the action explains purpose. Choose the stages from the study's dependencies, not from a fixed analysis template.

Keep stage files within the study folder. Make the active file or ordered stage sequence clear in the run instructions. When an entry script helps, list direct stage calls in order. Use explicit file references so scratch work cannot enter execution through a directory-wide search.

Keep one active implementation of each analysis step. A report may contain the analysis or use its outputs; maintain a single place where each calculation is defined.

## Block and chunk boundaries

Give each block a short action heading. The headings should form an outline of the analysis in execution order.

Keep operations that complete one task together. The code should expose the input being changed, the transformations, and the result. Use a new block when the purpose changes or a distinct analysis variant begins.

A coherent block can operate on several related variables. Keep each variable's expression and each independently meaningful selection rule visible. Group related transformations without merging distinct decisions into an opaque expression.

Keep requested diagnostics in a labeled check block. Retain intermediate counts or results at their points of creation when later checks need them. Explain findings in chat or notes rather than extending the transformation block with commentary.

For notebooks and reports, arrange cells or chunks in reading and execution order. Use short action headings and run the document from a fresh session. Keep requested narrative in the report body; keep agent explanations in chat or notes.

## Calls and pipelines within a block

Use a pipeline for related operations on the same working result. Keep each verb on its own line. A call may contain several related named expressions; break them onto separate lines when that helps scanning.

End a pipeline when the task changes, when a distinct result needs a name, or when further chaining would hide an intermediate state the reader needs to inspect. A new assignment is useful for that purpose; it is not required for every small transformation.

Keep formulas, mappings, and selected options beside their calls. Name a long expression near its use when the name clarifies its meaning. Call existing package operations directly instead of creating a forwarding layer to shorten the visible code.

Keep simple calls on one line. Wrap long expressions at meaningful parts. Use spacing and indentation to show structure without turning each argument into a separate visual block.

## Restructuring and references

Apply this process when the task includes reformatting or restructuring:

1. Read the active execution path. Identify names and boundaries that obscure the study's analysis.
2. Prepare an old-to-new mapping. List affected reads, writes, imports, stage calls, report includes, chunk references, and run instructions.
3. Ask whether to update those references unless already authorized. Continue independent style edits while dependent moves await an answer.
4. Apply approved moves and reference changes together. Search for obsolete references and run the affected entry point.

Existing references are dependencies to update, not reasons to retain confusing names. Preserve the study's methods and numerical meaning. If a reference update is declined, retain the dependent path and explain the unresolved structural issue in chat or notes. Ordinary analysis edits use current paths unless restructuring is part of the task.

## Presentation and review

Limit a local comment to one phrase or one short sentence after a step. Put rationale, concerns, and review findings in chat or notes. Keep warnings visible; apply the suppression conditions in the [main guide](../SKILL.md).

Read the final active sequence at every level: folders, files, headings, calls, and expressions. Check that names explain purpose, boundaries keep related work together, and choices stay visible.

For style-only changes, compare numerical outputs with the previous analysis using the study's settings and appropriate tolerances. Report structural and numerical findings separately. Matching results do not excuse hidden choices, confusing names, or unnecessary detours. State any limits that prevented execution or comparison.
