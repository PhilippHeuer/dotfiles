# Workflow

- Do not run long-running builds, compiles, or test/verification suites unless the user asks.
- Make the change, inspect the code, report back quickly.

# Tooling

Use the most structured and purpose-built tool that matches the task. Prefer specialized tooling over generic filesystem or text commands when it provides better semantic information.

## Code understanding and search

1. **CodeGraph** — preferred when the repository contains a `.codegraph/` directory and the task involves understanding symbols, relationships, dependencies, ownership, or call paths.

   * Use CodeGraph **before** `rg`, `find`, or broad filesystem exploration for repository-level code understanding.
   * Use it to trace callers/callees, definitions, references, and dependency relationships.
   * After identifying the relevant area, use more targeted tools such as `ast-grep` or `rg` to inspect exact source text.

2. **ast-grep** — preferred for syntax-aware searches and transformations when you need structural matching but do not need repository-level symbol or call-graph analysis.

   * Prefer it over `rg` when matching code structure, syntax, function shapes, imports, AST patterns, or similar constructs.
   * Use it for precise structural refactors where appropriate.

3. **ripgrep (`rg`)** — preferred for fast literal/text searches, broad discovery, and confirming where strings, identifiers, configuration values, or other exact text occurs.

   * Use it after CodeGraph when narrowing down a known code area.
   * Use it for non-structural searches where AST or graph analysis is unnecessary.

## Structured data and configuration

4. **jq** — preferred for reading, filtering, transforming, and querying JSON.

   * Use `jq` instead of manually parsing JSON with shell commands or ad-hoc scripts.
   * Use it when processing API responses, tool output, config files, lockfiles, CI metadata, or other JSON data.

5. **yq** — preferred for reading, querying, filtering, and transforming YAML (and when useful, YAML/JSON conversion).

   * Use `yq` instead of manually parsing YAML with text-processing commands.
   * Use it for CI configuration, Kubernetes manifests, Compose files, GitHub Actions, configuration files, and other YAML-based data.

<!-- CODEGRAPH_START -->
## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_explore` answers most code questions in one call — the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source. If it's listed but deferred, load it by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.
<!-- CODEGRAPH_END -->

<!-- RIPGREP_START -->
## ripgrep

For fast text-based code searching across the repository, use `ripgrep` (`rg`).

Use `rg` when you need to:

* Find definitions, references, imports, configuration keys, error messages, or specific strings.
* Search across many files quickly.
* Confirm whether a symbol/string exists when structural code navigation is unnecessary.
* Narrow down candidate files before reading or editing them.

Prefer `rg` over `grep`/`find` for repository-wide text searches.

Examples:

```bash
rg "SomeSymbol" .
rg "TODO|FIXME" src/
rg --glob '*.ts' "export class"
rg -n "someConfigKey" .
```

Useful options:

```bash
rg -n "pattern" .                 # include line numbers
rg -i "pattern" .                 # case-insensitive
rg -g '*.ts' "pattern" .          # restrict by glob
rg -l "pattern" .                 # print matching file names only
rg -C 3 "pattern" .               # show surrounding context
```

Do not use `rg` as a substitute for structural/AST-aware analysis when the distinction between syntax and plain text matters. For those cases, use `ast-grep` instead.
<!-- RIPGREP_END -->

<!-- ASTGREP_START -->
## ast-grep
For structural code searches and transformations, use `ast-grep`. It matches code by its syntax tree rather than by raw text, making it useful when whitespace, formatting, comments, or equivalent syntax variations should not affect the match.

Use `ast-grep` when you need to:

* Find a particular syntactic construct regardless of formatting.
* Search for calls, declarations, expressions, imports, or other language-level structures.
* Find patterns where specific parts of the syntax should be treated as variables/metavariables.
* Identify structurally equivalent code that a text search could miss or over-match.
* Perform AST-aware rewrites when explicitly requested.

Prefer `ast-grep` over `rg` when the question is about **code structure** rather than **text content**.

Examples:

```bash
sg -p 'foo($$$ARGS)' src/
sg -p 'const $NAME = $VALUE' src/
sg -p 'import { $A } from "$MODULE"' src/
```

For a specific language:

```bash
sg --lang typescript -p 'foo($$$ARGS)' src/
sg --lang python -p 'def $NAME($$$ARGS): $$$BODY' .
```

When using metavariables, prefer the smallest pattern that expresses the structural relationship you are looking for. Use `rg` first when the task is simply locating literal text; switch to `ast-grep` when syntax-aware matching is required.

Do not run AST-aware rewrites automatically. Only modify code with `ast-grep` when the user explicitly asks for that transformation or when the requested task clearly requires an automated structural edit.
<!-- ASTGREP_END -->
