# Mplus layout

Write the chosen model in native Mplus syntax. Keep command blocks easy to scan.

Apply the [shared conventions](conventions.md) to naming, files, and blocks. Use the `.inp` extension for Mplus input files. When another language prepares the input data, place its stage before the Mplus stage in the execution sequence.

- Start each command on a new line.
- End each statement with a semicolon.
- Keep each model statement on one line when it fits.
- Break long statements at variable groups.
- Keep lines within 90 characters and variable names within eight characters.
- Use `!` for a short section label or brief local comment.

Example of statement layout:

```text
MODEL:
  f BY i1 i2 i3;
```

Use the model supplied by the task. The example shows spacing and statement shape.

Use role placeholders for paths in guidance:

```text
DATA:
  FILE IS "[derive]/[input].dat";
```

Replace placeholders with the project's chosen paths. Keep preparation code in the project's chosen language. Group related recoding in coherent blocks or pipelines, keeping each expression and exclusion rule visible. Keep variable declarations, the selected model, estimation options, and requested output visible in native command order. Put model explanations and interpretation in chat or notes.

Keep distinct robustness models explicit, with their changed specification or options visible. For homogeneous batch work, search for an existing automation package before writing a generator. Use a short loop for remaining repeated work; custom functions still require a callback interface or a repeated nontrivial calculation that improves readability. Keep individual models as direct Mplus statements instead of a generic model factory.

Keep warnings visible in model output and any automation output. A suppression needs an identified condition, a documented justification, and checks for that condition. If selective suppression is unavailable, retain the warnings. Put interpretation in chat or notes.

Review both the final file structure and numerical outputs. For style-only changes, compare with the previous analysis. Matching estimates do not excuse hidden model choices or a confusing execution path.

Syntax references: [Mplus commands](https://www.statmodel.com/HTML_UG/chapter15v8.htm), [model statements](https://www.statmodel.com/HTML_UG/chapter17V8.htm), [line-length example](https://www.statmodel.com/usersguide/chap9/ex9.37.html).
