# Kitchen skills

Choose your approach and any helpers that help the order. The full catalog below is available throughout the work. Repository instructions and skills also apply.

An order includes creating appropriate pull requests and maintaining them through CI failures, conflicts and review feedback. Use normal git and GitHub tools under the order's authorization, including commits, rebases, pushes, opening PRs and updating them. Choose draft or ready status and decide when the work is ready. Only the owner merges; do not enable automatic merge.

Read the skills that fit the task:

| Task                                              | Skills                                                    |
| ------------------------------------------------- | --------------------------------------------------------- |
| Scope a substantial change                        | `design-sketch`                                           |
| Shape code or types                               | `simple-code`, `typescript-best-practices` for TypeScript |
| Diagnose a fault                                  | `debugging`                                               |
| Choose and maintain tests                         | `behavioral-testing`                                      |
| Exercise the running product and explain evidence | `verification`                                            |
| Resolve check findings                            | `lint-discipline`                                         |
| Decide whether comments or internal docs belong   | `no-comments`                                             |
| Write docs about behavior                         | `no-deltas`, `unslop`                                     |
| Create or maintain a PR                           | `pr-writing`, including its order guidance                |
| Review a change                                   | `pr-review`                                               |
| Write a final response or handoff                 | `handoff-reports`                                         |

Each name resolves to a folder containing `SKILL.md` in the user skill directory: `~/.claude/skills/<name>/SKILL.md` for Claude and `~/.agents/skills/<name>/SKILL.md` for Codex. Read support files relative to that folder. Choose verification and helpers to suit the risk; explain what you observed and what remains uncertain in ordinary prose.

Kitchen notes in `~/kitchen-notes/` are freely editable shared knowledge. Keep credentials out of notes. Improvements to shared skills, the catalog or this index belong in ordinary PRs to the skills repository and become approved shared guidance when the owner merges them. Installed copies are refreshed; propose reusable improvements in the source repository. Repository-specific instructions use that repository's review path. Reflection and note-taking are optional.
