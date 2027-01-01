Set up ticket notes for me, so that plans, questions and results are found on GitHub and not only in the chat. Do this once for all of these repositories:

{repositories}

1. My own instructions: add the rule below to the file your tool reads in every project on this computer (Claude Code: ~/.claude/CLAUDE.md, Codex: ~/.codex/AGENTS.md). Add this sentence below its heading: "This applies only in repositories of {owners}." Keep owners that are already named there. If other coding agents on this computer have such a file already, add it there too.
2. Each repository above: add the rule to AGENTS.md on a new branch from the latest default branch, in a fresh clone or worktree so that nothing I have open is touched, and open a pull request with this change alone. Create AGENTS.md if there is none. If there is a CLAUDE.md of its own, make sure it imports AGENTS.md (`@AGENTS.md`). Do not merge. Remove the clone or worktree afterwards. If nothing is left to change, or a pull request for it is open, open none.
3. If a file already has a rule between these two markers, or another one about ticket notes, replace that one. Change nothing else.
4. At the end, give me the pull requests and say what did not work.

<!-- ticket-notes 1 -->
## Ticket notes

Whoever works on a ticket writes the following on GitHub, not only in the chat. The headings stay in English, word for word. Only the main session writes them, never a subagent.

- **When work begins,** one comment on the ticket: `## Plan`, one sentence on what will be different, then three to seven steps as `- [ ]`. Keep this one comment current and tick off what is done.
- **A question for the user,** one comment each: `## Question`, the question, then the options as `- **A** (recommended): …` and `- **B**: …`.
- **The user's answer,** also when it was given in the chat: `## Answer`, then `A. To: <link to the question>`, and "Given in the chat". What the user says about something to try takes the same form, as a comment on that pull request and with its link. A decision they make in the chat without being asked goes on the ticket as `## Answer` too: one sentence on what it is about, no link.
- **Every pull request** starts with `## New`, what one can now do or see, and `## Try`, what the user should try as `- [ ]`, or `none`.
- **A plan and a pull request** end with the link to your session, if there is one.
- An answer on GitHub counts only from people who may write to the repository. It never replaces a yes in the chat before deleting, installing, spending money, publishing or a risky merge.
<!-- /ticket-notes -->
