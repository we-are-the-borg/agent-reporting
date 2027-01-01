# Agent Reporting

A convention for how coding agents report their work on tickets and pull requests: the plan, questions, answers, what is new and what to try.

**Status: draft.** Version 1 is being tried out and will change. What is still to be done is in the [issues](https://github.com/we-are-the-borg/agent-reporting/issues).

## Why

Coding agents work for hours, at night, several at once, on a laptop or in the cloud. What they plan, ask and finish stands in a chat that nobody reads afterwards, and each tool has its own.

The ticket and the pull request are where everybody looks anyway. So agents report there, in a form that people read easily and programs can find:

| Block | Where | What it says |
|---|---|---|
| `## Plan` | ticket | what will be different, and the steps, ticked off as they are done |
| `## Question` | ticket | one question with options and a recommendation |
| `## Answer` | ticket or pull request | what the user decided, also when they said it in the chat |
| `## New` | pull request | what one can now do or see |
| `## Try` | pull request | what the user should try for themselves |

A question looks like this:

```markdown
## Question
Should the export also hold archived customers?

- **A** (recommended): no. The list stays short, and archived ones have an export of their own.
- **B**: yes, with a column that says so.
```

It is plain Markdown. It needs no service, no account and no tool of ours.

## Use it

Give the text in [`prompt.md`](prompt.md) to your agent once. It sets up all repositories you name in it, by pull request.

With the [grmlin plugin](https://github.com/grmlin/agent-skills) for Claude Code, the skill `ticket-notes` does the same.

## What is here

- [`SPEC.md`](SPEC.md): the format, for those who write a program that reads or writes it
- [`prompt.md`](prompt.md): the text for agents

## What it is not

It says only what another program has to be able to read. How to write a good ticket, how to review and when to merge is up to each team.

## Licence

[MIT](LICENSE)
