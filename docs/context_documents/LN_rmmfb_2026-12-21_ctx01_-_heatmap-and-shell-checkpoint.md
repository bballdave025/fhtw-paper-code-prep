# CONTEXT DOCUMENT - Continuation

> Does this need to happen before a credible first result, or can it wait while compute runs?

## Project and continuation

**Project:** RMMFB / Reused Manuscript Fragments in Bindings  
**Repository:** bballdave025/fhtw-paper-code-prep  
**Local checkout:** C:\bballdave025\my_repos_dwb\fhtw-paper-code-prep  
**Branch observed:** formatting-pass  
**Prepared:** 2026-12-21T15:22:13-07:00  
**Timezone:** America/Denver  
**Continued from:** Ongoing Cygwin, scaffold, and formatting-pass discussion; exact chat title was not available in the workspace view.

**Intent:** Resume toward a credible local RMMFB inference and heatmap result. Keep shell-prompt and code-style work parked unless it blocks that result.

## Dave's working agreement

Begin every prompt completion with the exact blockquote above, before any heading or greeting. Use it to keep the work on the trunk and give one concrete next action.

## Current state

### Confirmed

- The checkout is on \`formatting-pass\`. Last observed Git status:
  - Modified: \`docs/dev_notes/deferred_until_after_mvp.md\`, \`structure.sh\`.
  - Untracked: \`.portable.bashrc\`, \`PortableProfile_README.md\`, \`docs/dev_notes/unsaved_experiment_reports/\`, \`portable_profile.ps1\`, \`structure.ps1\`, and \`validate_env.py\`.
- Cygwin \`jq\` installed. A fontconfig-cache postinstall step reported a segmentation fault; Dave does not expect to use X Windows and does not currently consider that relevant.
- All four emitted notebooks passed the JSON-shape check: \`00_data_exploration_sels_cygwin.ipynb\`, \`01_model_build_sels_cygwin.ipynb\`, \`02_training_sels_cygwin.ipynb\`, \`03_inference_quick_explore_sels_cygwin.ipynb\`.
- One \`structure.sh\` run reported \`OK: scaffold created or verified at /tmp/tmp.XXXXXXXXX1/sels_cygwin\`.
- Pre-run tree/hash snapshot: \`/tmp/sels_cygwin_baseline.XXXXX1\`. Repository baseline counts were 42 tree entries and 36 file hashes. The post-run comparison has not been verified here.
- No inference, heatmap, training, SageMaker execution, or code profiling has run on any machine in this conversation.
- No code has been committed in this continuation. Preserve the existing local worktree changes and untracked files.

### First action: rights email check

Dave previously directed that email be checked for new usage information from FamilySearch legal, [Person 1], or [Person 2] before the listed validation and experiment work. That check has not been completed in this conversation. Check those messages first and report what was found. Do not infer permission from silence or unrelated repository notes.

### Next work after email review

1. Compare post-run scaffold tree and hashes with the saved baseline. Establish idempotency and identify repository writes.
2. Review the Bash marker scan below in context; Markdown and executable code are mixed in its results.
3. Test \`validate_env.py\` on Cygwin with the intended Conda and/or \`venv\` cases.
4. Run and inspect \`structure.ps1\` in PowerShell; repeat applicable validation there.
5. Clean temporary outputs only after identifying what is needed for comparison.
6. Review generated files and checks, then commit only when explicitly ready.
7. Run one local image with default ImageNet weights and ResNet-50; inspect inference and heatmap outputs.
8. Prepare a PR before the broader SageMaker run. Include the agreed profiling plan and cost-estimation fields. Do not launch paid compute until code path, data scope, and spending choice are ready.

Do not claim any step is complete until its output is observed.

## Bash closing-marker scan to retain

Dave wants to keep this exact Perl command for a focused review:

\`\`\`bash
find . -path './.git' -prune -o -type f -print0 |
  xargs -0 perl -0777 -ne '
    while (
      /(?m)^[ \t]*(?:fi|done|esac)\b[ \t]*\r?\n
        (?![ \t]*\#\#endof:)
        (?=[ \t]*\S)
      /gx
    ) {
      my $line_number =
        1 + (substr($_, 0, $-[0]) =~ tr/\n/\n/);
      my $matched_line =
        substr($_, $-[0], $+[0] - $-[0]);
      $matched_line =~ s/\r?\n\z//;
      print "$ARGV:$line_number:$matched_line\n";
    }
  '
\`\`\`

Last reported candidates:

\`\`\`text
./.portable.bashrc:116:  fi
./.portable.bashrc:242:  fi
./.portable.bashrc:296:  fi
./.portable.bashrc:299:  done
./.portable.bashrc:303:  done
./.portable.bashrc:386:    fi
./.portable.bashrc:387:  fi
./.portable.bashrc:417:    fi
./.portable.bashrc:421:  fi
./.portable.bashrc:447:  fi
./.portable.bashrc:484:  fi
./.portable.bashrc:498:    fi
./.portable.bashrc:787:  fi
./.portable.bashrc:801:  fi
./.portable.bashrc:981:    fi
./.portable.bashrc:1039:    esac
./.portable.bashrc:1074:    fi
./.portable.bashrc:1087:    fi
./.portable.bashrc:1088:  done
./.portable.bashrc:1095:    fi
./.portable.bashrc:1096:  done
./.portable.bashrc:1101:  done
./.portable.bashrc:1106:  fi
./.portable.bashrc:1107:  done
./.portable.bashrc:1121:    fi
./.portable.bashrc:1129:    fi
./.portable.bashrc:1139:  fi
./docs/dev_notes/deferred_until_after_mvp.md:301:done
./structure.sh:509:  esac
./structure.sh:613:  fi
\`\`\`

Line 116 of \`.portable.bashrc\` was inspected: it closes the \`if\` in \`git_branch_func\`; the function closes on the next line with \`}\`. Review all candidates before editing. The scan is a candidate finder, not proof of a defect. Dave also wants a later analogous check for closing braces; keep that separate rather than broadening this command mid-run.

## Prompt work: parked

- Dave plans to change the static label in both \`.bashrc\` and \`.portable.bashrc\` from \`conda environment\` to \`venv or conda environment\`. No shell files were edited here.
- Keep Conda and \`venv\` automatic environment-name prefixes enabled. Typical activation indicators: Conda uses \`CONDA_PREFIX\` / \`CONDA_DEFAULT_ENV\`; activated \`venv\` uses \`VIRTUAL_ENV\` and often \`VIRTUAL_ENV_PROMPT\`. \`VIRTUAL_ENV\` does not identify Conda.
- \`settitlestring\` is not fixed. The embedded title escape in \`PS1\` can override a title emitted from \`PROMPT_COMMAND\`; the inspected function also has malformed \`ps1_stripped_incr= sed ...\` lines and unsafe prompt-command replacement. Do not edit it until title work is intentionally resumed.
- Debian's \`debian_chroot\` is an optional chroot label, unrelated to Conda and \`venv\`.
- Full prompt discussion: [Conda, venv, Bash prompts, and terminal titles](https://github.com/bballdave025/rmmfb-private/blob/main/docs/dev_notes/NOTE_conda_venv_bash_prompt_and_terminal_titles_2026-12-21.md).
- Cygwin has a real historical Red Hat connection through Cygnus Solutions, but it is not a Red Hat Linux distribution.

## Code style guide: separate workstream

A separate Code Style Guide LN and PCDP will be useful when the cross-repository style work resumes. That work has its own rules, refactoring decisions, deadline exceptions, and PR review; it does not need to precede the first credible RMMFB result.

Keep and review the Perl command in a focused, timeboxed pass. If review outlasts the Pomodoro, leave a concise note in \`fhtw-paper-code-prep/docs/dev_notes/\` on \`main\`, then return to the RMMFB trunk. Do not let style review block the first result.

## First response in the resumed chat

Start with the exact prioritization blockquote at the top of this LN. Briefly acknowledge the handoff, then check the requested usage emails first. Do not begin with a repository-wide style refactor or prompt-function rewrite.

*End of context document.*
