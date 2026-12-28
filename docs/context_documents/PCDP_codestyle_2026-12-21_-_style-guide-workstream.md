# Pre-Context-Document Prompt - Code Style Guide workstream

> Does this need to happen before a credible first result, or can it wait while compute runs?

## Current work

Project identifier: codestyle.

This is a separate workstream for documenting and applying Dave's preferred coding style across repositories, with later review of outstanding PRs. It does not need to precede the first credible RMMFB result.

## Upcoming context document

The next message will be:

LN_codestyle_2026-12-21_ctx01_-_style-guide-workstream.md

Location: fhtw-paper-code-prep/docs/context_documents/.

Treat it as the current style-workstream checkpoint. It contains Dave's preferences, refactoring modes, source files to inspect, the two-space ##endof: rule, Python/NumPy docstring conventions, shell usage-string preference, and PR-review scope.

## Instructions for the next response

- Begin with the exact blockquote above.
- Briefly acknowledge the loaded context.
- Discuss current evidence for Dave's style and any ambiguities before drafting CODING_STYLE_GUIDE.md.
- The requested destination for the guide is bballdave025/dwb-ip-notes/auxiliaries/CODING_STYLE_GUIDE.md; this LN/PCDP are only the handoff, not the guide itself.
- Confirm the desired refactoring scope before changing existing code. Respect deadline mode and collaborator conventions.
- Inspect multimodal-jupy-logger on the correct branch (approximately initial-code-and-pdf-and-tee, not main) if it is relevant and accessible.
- Do not run a repository-wide rewrite, commit/merge a PR, or treat the style work as an RMMFB prerequisite without a task-specific request.
- Treat the Perl fi/done/esac scan as a retained candidate-finding tool, not an automatic edit list.

## Core choices already stated

- The guide is the perfect-world style reference. Under deadlines, consistency with surrounding code may decide not to refactor. New code from scratch can use the ideal style if that does not add avoidable risk.
- Use two-space indentation where approved; line maximum is still uncertain at 78 versus 79.
- Put ##endof: at closing constructs with exactly two spaces after its colon, using the language comment syntax.
- Use NumPy-style Python docstrings with types and optional Results; do not force Returns: None.
- Include finally in try/except blocks, even as finally: pass, unless useful cleanup/reporting belongs there.
- Predeclare variables when they must be used outside an inner/branch scope; avoid blanket top-of-function declaration in Python.
- Use a quoted heredoc for long shell usage text; keep usage accessible through the command's help option.

*End of PCDP.*
