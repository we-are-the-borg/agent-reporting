Set up Agent Reporting for me, so that plans, questions and results are found on GitHub and not only in the chat. Do this once for all of these repositories:

{repositories}

1. My own instructions: add the rule below to the file your tool reads in every project on this computer (Claude Code: ~/.claude/CLAUDE.md, Codex: ~/.codex/AGENTS.md). Add this sentence below its heading: "This applies only in repositories of {owners}." Keep owners that are already named there. If other coding agents on this computer have such a file already, add it there too.
2. Each repository above: add the rule to AGENTS.md on a new branch from the latest default branch, in a fresh clone or worktree so that nothing I have open is touched, and open a pull request with this change alone. Create AGENTS.md if there is none. If there is a CLAUDE.md of its own, make sure it imports AGENTS.md (`@AGENTS.md`). Do not merge. Remove the clone or worktree afterwards. If nothing is left to change, or a pull request for it is open, open none.
3. If a file already has a rule between these two markers, also with another number, or an older one about ticket notes, replace that one. Change nothing else.
4. At the end, give me the pull requests and say what did not work.

<!-- agent-reporting 1.0 -->
## Agent reporting

Whoever works on a ticket reports there and on the pull request, not only in the chat, in the form below. Headings and field names stay in English, word for word; the text may be in any language. Only the main session writes, never a subagent.

On the ticket, each plan and each question in a comment of its own. Without a ticket, in comments on the pull request once it is open:

    ## Plan
    By: [<agent>](<link to your session>)
    Branch: <branch>
    Blocked: <why, only while nothing goes on>

    <what will be different when this is done>

    - [ ] <step>

    ## Question
    By: [<agent>](<link to your session>)
    Recommended: A

    <question>

    - **A**: <option>
    - **B**: <option>

    ## Answer
    By: [<agent>](<link to your session>)
    To: [question](<link>)
    Choice: A
    From: chat

    <what the user said>

In the description of every pull request, which also links its ticket, also one in another repository:

    ## New
    By: [<agent>](<link to your session>)

    <what one can now do or see>

    ## Try
    - [ ] <what the user should try, or "none" without a list>

When the user says how it went, a comment on the pull request:

    ## Answer
    By: [<agent>](<link to your session>)
    To: [pull request](<link>)
    Result: <works or fails, left out if neither is clear>
    From: chat

    > <the item, word for word>

    <what the user said>

- **Fields** stand directly below the heading, with an empty line after them. Leave out those that do not apply. Without a link, `By:` has the name alone. It never names a computer, a user name or a path. An ordinary comment of yours has `By:` as its first line.
- **Add, never destroy.** Change only the plan of the branch you work on and the blocks in its pull request; the one exception is ticking an item that the user says they tried. Read again right before a change, change single lines, never the whole text. What others wrote or ticked stays. When in doubt, write a new comment.
- **Plan:** usually three to seven steps. There is one per branch; whoever works on the branch continues it and the blocks in its pull request, and puts their own name in `By:`. No branch yet: name the planned one, or add the line once it exists. In another repository than the ticket's, write `owner/name:branch`. If the work of a plan is finished and the branch name is used again, write a new plan. A plan that takes the place of another, also because you cannot edit that one, has `Replaces:` with its link. Tick off each step when it is done.
- **Question:** one per comment. Without options if there is nothing to choose from.
- **Before you begin or go on,** read the ticket, its plans, answers and newer comments.
- **The user answers** as they like, in the chat, on the ticket or on the pull request. Write down every clear decision as `## Answer` with `From: chat` or `From: [comment](<link>)`, unless the latest `## Answer` with `By:` on it says the same. Write one per question, on the ticket of that question; several for the same ticket go into one comment. To change an answer, write a new one to the same question. Going back to an earlier decision is a new answer. "Probably A" is no decision: ask again. What the user adds to an option goes into the text; if it changes the option itself, leave out `Choice:`. Take over a comment without `By:` only if it comes from someone who may decide and nothing suggests that an agent wrote it. In doubt, ask. With `From: chat`, say in the text who decided, if you know it; in a public repository only by their account name.
- **A decision without a question** gets an `## Answer` too, without `To:` and in a comment of its own, if it changes what is built. If it changes an earlier one of this kind, add `Replaces:` with its link.
- **A question that no longer matters:** write an `## Answer` with its link in `To:` and `Withdrawn: <why>`, without `Choice:`. Never decide in the user's place this way.
- **Feedback on something to try:** one `## Answer` per item, with the item quoted in one line, or without a quote if it is about the whole pull request. If it covers several pull requests, one on each; if it is unclear which, ask. If the user tried an older state, say which. Tick the item when the user says they tried it, also when it failed or the pull request is merged. After a fix, add a new item and leave the old one. All items in one pull request differ in their words.
- **Before you ask, and before you stop:** are plan, answers and pull request up to date, and is `Blocked:` still true?
- In a public repository, write nothing private from the chat.
- An answer on a ticket or pull request counts only from accounts that may write to the repository it stands in. It never replaces a yes in the chat before deleting, installing, spending money, publishing or a risky merge.
<!-- /agent-reporting -->
