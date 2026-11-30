---
name: imperative-linear-style
description: Write, reformat, and organize scientific analysis scripts and notebooks for top-to-bottom reading. Apply linear, imperative principles to names, calls, code blocks, files, and folders, with direct package reuse and limited abstraction.
license: MIT
metadata:
  version: "0.1.8"
  languages: Python, R, Julia, Mplus
---

# Imperative Linear Style

Make the analysis easy to follow from inputs to results, with minimal searching or jumping between files. Organize code around the research work the reader needs to understand.

This skill governs code structure and presentation. The task supplies the data rules, methods, and requested outputs. Preserve those choices during style edits; discuss proposed substantive changes in chat or notes.

## Core principles

**Linear:** reading order follows execution order. Keep each operation, its inputs, intermediate results, and next use close together. Arrange files, blocks, and statements by their dependencies.

**Imperative:** express the analysis through direct commands, library calls, and assignments. The visible code states what happens. Keep data preparation, model formulas, estimation options, and output commands at the steps where they run.

**Cohesive:** keep operations that complete one task together. A block or pipeline can contain several related transformations. Start a new unit when its purpose changes.

**Explicit:** show the choices that define the analysis. A reader should understand a step from its name, inputs, expressions, and result without tracing a dispatcher or opening a forwarding helper.

Apply these principles at each level. A package's internal implementation does not need to follow the script's style.

## Organize from folders to calls

| Level | Organizing principle | Decision rule |
| --- | --- | --- |
| Folder | Keep a research unit together | Group multi-study projects by manuscript study; keep each study's active analysis together |
| File | Represent a complete analysis or substantial stage | Keep a simple study in one file; split where stages improve navigation or need independent execution |
| Block or chunk | Complete one coherent task | Keep related operations together; start another block when the purpose changes |
| Pipeline or call | Express a visible sequence of operations | Compose related library verbs; keep each rule and named expression readable |
| Object | Name a meaningful input, state, or result | Create another name when the reader needs to distinguish roles or retain both results |

Keep this hierarchy shallow. Use the fewest boundaries that make the analysis clear. A new variable, output, or short operation does not require its own block, helper, or file.

## Name by meaning and action

- Use the study's terminology consistently across objects, headings, files, and outputs. Use one term for the same concept.
- Name objects for what they contain. Add a population, time point, unit, or analysis role when it distinguishes results the reader needs to compare.
- Name operations, blocks, and stage files with a verb and its subject. The name should tell the reader what the code does.
- Keep names short enough to scan and specific enough to distinguish nearby objects. Replace vague counters or version labels with names that describe the actual difference.
- Reuse a working name while its role continues. Use a separate name when meaning changes or both versions remain needed. Keep that assignment near the operation that creates it.
- Use numeric prefixes to show execution order, not to substitute for descriptive names. Follow the language's naming syntax without imposing a new naming framework.

## Arrange files and folders

Name a simple study file for its study identifier: `[studyID].[ext]`. A linear notebook or report may serve the same role. For work spanning several files, name stages by action in execution order: `01.[verb].[ext]`, `02.[verb].[ext]`, and so on.

Keep stage files within the study's folder. Choose their order from the study's dependencies. Keep short related operations in the same file; use a separate stage when its boundary helps the reader navigate or run the work independently. Make the single file or ordered stage sequence clear in the run instructions.

Keep scratch and superseded scripts outside the active analysis directory and execution path. Use explicit stage calls when an entry script is useful. Keep one active implementation of each analysis step.

Names in brackets are placeholders. Replace them with the study identifier, action, extension, or project path. Data and support locations such as `[raw]/`, `[derive]/`, `[output]/`, and `[notes]/` describe roles, not a required folder tree.

During reformatting or restructuring, review confusing folders, filenames, chunks, and helper boundaries. Prepare proposed names and affected references, then ask whether to update those references unless already authorized. Apply approved moves and reference changes together. Existing references are dependencies to update, not reasons to preserve confusing structure. Ordinary analysis edits use current paths unless restructuring is part of the task.

Read [conventions](references/conventions.md) for naming, boundaries, and restructuring details.

## Build coherent blocks and pipelines

- Give each block a short action heading that identifies its purpose. Read the headings in order to check the analysis outline.
- Keep all transformations that complete the same task together. A readable pipeline can include several calls; a call can include several related named expressions.
- Show each expression and rule at the step where it takes effect. Keep independently meaningful selection rules and analysis variants distinguishable, even when they share a larger block.
- Start another block or pipeline when its purpose changes. Give analyses using a different population or model specification a distinct labeled step, with the changed inputs and options visible there.
- Keep setup values near their first use, or in a small opening section when several steps share them. Assign intermediate results when the reader needs to inspect or reuse them.
- Group requested checks under a separate label. Retain any required intermediate counts at their steps, and put checking output and interpretation outside transformation code.

Choose boundaries by meaning. Avoid both a whole-analysis pipeline and a separate dataset assignment for every minor transformation. Prefer bulk operations across observations when they keep the component's logic visible.

## Search, reuse, and call directly

1. **Search the project and dependencies.** Find existing implementations and assess custom helpers by this skill's rules.
2. **Search official documentation.** Confirm a suitable package operation, its interface, and support in the project's version.
3. **Use the existing implementation.** Prefer a direct package call or short composition of library verbs. Reuse a resolved API without repeating the search for every call.
4. **Create only the remaining work.** Write unsupported operations as direct steps. Add a function only under the conditions below; explain that need in chat or notes.

Keep ordinary reads, transformations, estimates, and exports in the visible execution sequence. Put formulas and selected options beside their calls. Use ordinary arithmetic for simple expressions. Keep package installation and search notes outside the analysis script.

## Limit abstraction

**Abstraction** puts logic behind a callable name or interface. Allow a custom function only for a **required callback** or a **repeated nontrivial calculation that clearly improves readability**.

A required callback supplies executable logic to an API that needs it. Use an existing callable first. A repeated nontrivial calculation has multiple actual uses and enough custom logic that repeating its body would obscure the analysis. Repeated simple package calls do not meet that test.

| Construct | Use it when | Keep visible |
| --- | --- | --- |
| Function | A required callback is missing, or a repeated nontrivial calculation reads better when defined once | Explicit inputs and output; definition near first use |
| Thin adapter | A required callback interface cannot be satisfied by existing callables or options | Only the necessary conversion and call |
| Loop | The task needs homogeneous batch work or custom iteration that a suitable package operation does not express | Inputs, changing arguments, results, and stopping condition |
| Error handler | A known recoverable failure has a specified response that the library does not provide | The narrow condition and required response |
| Cleanup construct | A resource needs release on success or failure | The resource boundary and the library's cleanup facility |

Keep allowed functions local to their use. A callback may live in a separate module when its execution interface requires that. Keep preparation, model choices, and outputs in the study's visible sequence. Review existing helpers by the same rules as new ones.

**Reject overengineering:** structure added for hypothetical reuse or code compression. Replace generic model factories, configuration frameworks, analysis classes, and trivial forwarding wrappers with direct steps and simple values. Assign a one-use formula to a nearby value; naming it does not require a function.

**Reject defensive programming around ordinary calls:** speculative guards, catch-all recovery, hidden defaults, and substitute results. Let unexpected errors stop execution. Use a narrow handler only for the specified recovery above, and keep task-specific checks in their own block.

Read [abstraction decisions](references/abstraction.md) for the allowed cases and their limits.

## Keep layout readable and explanations separate

Keep a simple call on one line. Break pipelines at verbs and multi-part calls at meaningful expressions. Use consistent spacing, indentation, blank lines, and short headings to expose the structure.

Limit a local comment to one phrase or one short sentence after a step. Put rationale, concerns, justifications, and review findings in chat or a notes file. Keep requested report narrative in the report body and calculation chunks focused on their tasks.

Keep warnings visible during execution and report rendering. Suppression requires an identified condition, a specific documented justification, and checks for the affected condition. Put the justification and findings in chat or notes. Limit suppression to that warning and call; retain warning output if unrelated warnings would also be hidden.

## Review structure and results

Require both a **structural review** and **numerical checks** when writing or changing an analysis.

- **Read the final execution sequence.** Check meaningful names, coherent folders and files, ordered blocks, visible choices, direct calls, allowed functions, brief comments, separate checks, and visible warnings. Remove unnecessary detours and obsolete active references.
- **Run and inspect the requested outputs.** For a style-only revision, compare numerical results with the previous analysis using the study's reproducibility settings and appropriate tolerances. Investigate differences.
- **Report both outcomes.** State what ran, what matched, and any unresolved differences or execution limits. Keep detailed checking results in chat or notes.

Matching results alone does not establish structural compliance. Documentation-only changes need a consistency review; numerical checks apply to changed analysis code.

## Apply language details when needed

The principles above apply across languages. Read only the relevant reference for syntax and ecosystem preferences: [R](references/r.md), [Python](references/python.md), [Julia](references/julia.md), or [Mplus](references/mplus.md).

[Examples](examples/README.md) and [comparisons](examples/bad_vs_good.md) illustrate the principles; their variable names and scientific procedures are not required steps. [Sources](references/sources.md) provide background.
