<h1 align="center">Imperative Linear Style</h1>

<p align="center">An agent skill that makes research analysis scripts read top to bottom, in the order they run.</p>

Coding for research differs from software engineering in both process and purpose. A research script is the record of an analysis, and a researcher has to read it to check every choice. This skill keeps an agent away from the engineering habits that get in the way: helper wrappers, generic frameworks, defensive error handling, and logic scattered across files. The agent writes code a researcher can read from top to bottom.

## Install

```sh
npx skills add herbhuang/imperative-linear-style
```

## Quick Start

Ask the agent to write or reformat an analysis script:

```text
Use imperative-linear-style to reformat study1.R
```

To apply the rules without the skill, copy [AGENTS.md](AGENTS.md) into your project's instruction file.

## Documentation

| Topic | Link |
|---|---|
| Full guide | [SKILL.md](SKILL.md) |
| Naming, files, and restructuring | [conventions](references/conventions.md) |
| Functions, loops, and error handling | [abstraction](references/abstraction.md) |
| Language details | [R](references/r.md), [Python](references/python.md), [Julia](references/julia.md), [Mplus](references/mplus.md) |
| Examples | [layouts](examples/README.md), [comparisons](examples/bad_vs_good.md) |

## References

- [Gentzkow and Shapiro: Code and Data for the Social Sciences](https://web.stanford.edu/~gentzkow/research/CodeAndData.pdf)
- [DIME Analytics Coding Guide](https://worldbank.github.io/dime-data-handbook/coding.html)
- [Julia Performance Tips](https://docs.julialang.org/en/v1/manual/performance-tips/)
- [Mplus command syntax](https://www.statmodel.com/HTML_UG/chapter15v8.htm)
- [让AI写出研究者风格的代码](https://www.bilibili.com/video/BV1bWbn6EEkz/), the original inspiration

Notes on each are in [sources](references/sources.md).

## License

[MIT](LICENSE)
