# CONTEXT DOCUMENT - Code Style Guide workstream

> Does this need to happen before a credible first result, or can it wait while compute runs?

## Project identifier and purpose

**Project identifier:** codestyle  
**Workstream:** Create and refine Dave's perfect-world CODING_STYLE_GUIDE.md, then apply it selectively across repositories and review outstanding pull requests.  
**Repository containing this handoff:** bballdave025/fhtw-paper-code-prep  
**Guide destination requested earlier:** bballdave025/dwb-ip-notes/auxiliaries/CODING_STYLE_GUIDE.md  
**Prepared:** 2026-12-21  
**Timezone:** America/Denver

This is a separate workstream from RMMFB execution. It should not precede the first credible RMMFB result. When Dave resumes it, use the guide as the ideal style specification, and ask how much refactoring is wanted for the current task.

## Standing prioritization question

Begin every prompt completion with this exact blockquote before any heading or greeting:

> Does this need to happen before a credible first result, or can it wait while compute runs?

Use it to keep work on the trunk. The marker-scan command is useful to retain, but it is not a release gate.

## Intent and boundaries

Dave wants a reusable guide for chats that will help him:

- learn and explain his preferred style,
- reformat existing code when the task and time allow,
- update the guide as examples expose unclear rules,
- inspect repositories and open/unmerged PRs for merge readiness,
- keep format-only changes separate from behavior changes where practical.

The perfect-world guide does not mean every deadline task should refactor all surrounding code. Before changing an existing file, ask how much refactoring is in scope. If deadline pressure or consistency with existing code decides the question, follow that decision. For new code written from scratch, use the guide from the start when it does not create unnecessary delay.

The first deliverables are the guide and a collaborative review plan. Do not launch a repository-wide rewrite by default. Do not commit, merge, or push a refactor without the applicable request and review.

## Sources and prior work to consult

Ground the guide in Dave's own examples and documents, including:

- no-code-jupyter-nb/src/no_code_jupyter_nb/format_style.py
- no-code-jupyter-nb/docs/dev_notes/NOTE_render_style_codegen_conventions.md
- relevant LNs and docs from no-code-jupyter-nb
- the multimodal-jupy-logger branch named approximately initial-code-and-pdf-and-tee; confirm the exact branch before inspection, and do not default to main
- examples from fhtw-paper-code-prep, including Python and Bash
- Dave's shell dotfiles and the current settitlestring discussion when Dave provides or confirms the current source

Do not assume snippets from memory reflect the latest working files. Inspect current source and distinguish observed rules from proposed rules.

## Current style preferences

### General layout and readability

- Use two-space indentation in the languages and contexts where Dave has shown it. Preserve language syntax and required conventions.
- Keep lines at roughly 78 or 79 characters; Dave has not settled which exact maximum is preferred.
- Prefer descriptive names and use line wrapping to keep names readable.
- Keep a blank line between the closing triple-quoted Python docstring and the first executable statement in a function.
- Keep call-site continuations distinct from function-definition parameter layout. For a call, arguments are commonly indented two spaces and the closing parenthesis returns to the caller's indentation. A def signature uses Dave's separately demonstrated parameter and closing-parenthesis layout.
- For adjacent string literals in a call, Dave prefers direct concatenation, e.g.:

~~~python
print(
    "First part and "
    "second part"
)
~~~

He dislikes redundant nested parentheses around that string expression. If another string-wrapping pattern is ambiguous, ask or show a small example rather than inventing a rule.

### End-of markers

Use Dave's marker to make the closing construct easy to scan. The marker token is ##endof: with exactly two spaces after the colon before the description. Keep the marker on the closing line, following the language's comment syntax.

Examples:

~~~bash
fi ##endof:  if [ condition ]
done ##endof:  while reading a file
} ##endof:  function_name
~~~

In C, C++, and Java, use the language comment form with a separating space:

~~~cpp
} // endof:  function_name
~~~

For Python and other languages, use the correct comment syntax. At the end of a function or method, identify it by name. For loops or conditionals, name the block and optionally add a short description. Dave uses this across languages so closing markers remain visually distinct from ordinary text.

Do not infer that every scanner hit is a defect. The exact Perl command and last candidates are recorded in the RMMFB continuation LN created on 2026-12-21. Review surrounding lines, file type, and whether an example is documentation before editing. A separate later pass may define a closing-brace scan.

### Python documentation and layout

- Use NumPy-style docstrings as the preferred standard, including parameter and return types in the documented entries.
- Use a two-space indent inside the docstring to match Dave's overall layout, even if external NumPy examples use four spaces.
- Include Parameters, Returns, Raises, or Results sections when relevant. Results is optional and useful when documenting outputs or effects. Do not add a forced Returns: None section for a function with no return value.
- Definition parameters and closing parentheses have their own layout and should not be formatted like ordinary calls.
- For wrapped calls, use the examples Dave approved: call arguments can be indented two spaces, while the closing parenthesis returns to the call's indentation. Adjacent string literals can be concatenated directly without extra nested parentheses.
- For try/except blocks, Dave prefers a finally clause even when it only contains pass. Put useful cleanup or reporting there when appropriate; do not invent work just to fill it.

### Shell functions and scripts

- Prefer a user-visible usage string over source-only comment documentation when a script/function has a help interface.
- For long usage text, define the lower-case usage variable with a quoted heredoc so examples containing dollar signs, command substitutions, and backticks remain literal. Exporting is Dave's likely convention for .bballdave025_bash_functions; if a variable is consumed only in the current Bash process, explain that export may not be needed.
- Handle --help as successful help display (exit status 0); malformed invocation can print usage to stderr and return nonzero.
- Preserve existing PROMPT_COMMAND behavior and capture the prior command's exit status before running extra prompt hooks.
- Keep interactive prompt/title work isolated from the RMMFB model path unless it becomes a concrete blocker.

### Cross-language scoping and predeclaration

Dave does not want all Python locals automatically predeclared at a function's top. Predeclare or otherwise make a variable available when it must be used outside a nested/branch scope, especially to make a future C++ translation's scoping explicit. Do not add top-of-function declarations for variables used only inside one branch. In C++/Java and other languages where declaration and initialization are separate idioms, follow the language's requirements while retaining the intended scope clarity.

## Refactoring decision rule

Before changing existing code, establish which mode applies:

1. **Deadline / narrowly scoped fix:** preserve local conventions and avoid broad formatting or scope changes unless required for correctness.
2. **Targeted improvement:** refactor only the named files/sections and explain behavior-preserving edits.
3. **Dedicated style pass:** apply the guide consistently across explicitly scoped files, inspect diffs for behavior changes, and run the requested checks.
4. **New code from scratch:** start in the guide's style unless project conventions or a deadline explicitly point elsewhere.

Do not assume mode 3 just because the guide exists. Existing code may belong to collaborators; do not make it harder for maintainers to read by applying a personal style without an agreed scope.

## PR review scope

When reviewing unmerged PRs, determine for each whether it should be merged, revised, or left open/closed, based on its purpose, current base, changes, checks, dependencies, and whether the work is still wanted. Outstanding means not merged, not necessarily high quality. Do not merge automatically. First determine whether it needs style-only changes, behavior fixes, tests, or a decision from Dave.

## Immediate status

- This LN and its companion PCDP are the first codestyle context documents.
- The guide itself has not been written.
- No repository-wide formatting pass or PR review is authorized by this checkpoint.
- The RMMFB formatting-pass worktree has unrelated modifications/untracked files. Keep the two codestyle files isolated in their own commits and do not include other paths.

## First response in a fresh Code Style Guide chat

Start with the exact prioritization blockquote. Acknowledge this handoff, then help Dave review/refine the style guide inputs before drafting CODING_STYLE_GUIDE.md. Confirm scope and deadline mode before editing existing repository code. Do not begin with a repo-wide formatting run.

*End of context document.*
