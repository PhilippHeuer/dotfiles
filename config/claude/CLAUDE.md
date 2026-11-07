# Workflow

- Do not run long-running builds, compiles, or test/verification suites unless the user asks.
- Make the change, inspect the code, report back quickly.

# Tooling

Use the most specific tool for the job:

1. **CodeGraph**: only if `.codegraph/` exists at the repo root (never index it yourself). Use it first to locate code, definitions, references, callers/callees and dependencies. Prefer the `codegraph_explore` MCP tool (load via tool search if deferred); otherwise run `codegraph explore "<symbols or question>"`.
2. **ast-grep (`sg`)**: structural matches (calls, declarations, imports, function shapes) where formatting shouldn't matter, e.g. `sg --lang ts -p 'foo($$$ARGS)' src/`. Only rewrite code with it when the user asks or the task clearly requires a structural edit.
3. **ripgrep (`rg`)**: literal/text searches (strings, identifiers, config keys, error messages). Use it instead of `grep`.
4. **fd**: find files by name/path. Use it instead of `find`.
5. **sd**: find-and-replace in files (`sd 'old' 'new' file`). Use it instead of `sed`.
6. **jq** for JSON, **yq** for YAML. Never parse these with text tools or ad-hoc scripts.
7. **duckdb**: query CSV/Parquet/JSON data with SQL (`duckdb -c "SELECT ... FROM 'file.csv'"`) instead of writing ad-hoc scripts.
8. **just**: if a `justfile` exists, use its recipes (`just --list`) for build/test/run instead of guessing commands.
