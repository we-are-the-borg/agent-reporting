# Agent Reporting

A convention for how coding agents report their work on tickets and pull requests: the plan, questions, answers, what is new and what to try.

**Status: draft.** Version 1.0 is being tried out and can still change. What is still to be done is in the [issues](https://github.com/we-are-the-borg/agent-reporting/issues).

## Why

Coding agents work for hours, at night, several at once, on a laptop or in the cloud. What they plan, ask and finish stays buried in a chat that nobody reads afterwards, and each tool has its own.

The ticket and the pull request are where everybody looks anyway. So agents report there, in a form that people read easily and programs can find:

| Block | Where | What it says |
|---|---|---|
| `## Plan` | ticket | what will be different, and the steps, ticked off as they are done |
| `## Question` | ticket | one question with options and a recommendation |
| `## Answer` | ticket or pull request | what the user decided or found when trying, also when they said it in the chat |
| `## New` | pull request | what one can now do or see |
| `## Try` | pull request | what the user should try for themselves |

Without a ticket, all of it goes on the pull request.

On a ticket it looks like this. The agent asks:

```markdown
## Question
By: [Claude Code](https://example.com/session/1)
Recommended: A

Should the export also hold archived customers?

- **A**: no. The list stays short, and archived ones have an export of their own.
- **B**: yes, with a column that says so.
```

You answer as you like, there or in the chat: "fine, leave them out, but show how many". The agent writes it down, so that the next one finds it:

```markdown
## Answer
By: [Claude Code](https://example.com/session/1)
To: [question](https://example.com/tickets/12#comment-3)
Choice: A
From: chat

Anna: leave them out, but show how many were left out.
```

Agents write in this fixed form, people never have to. And agents only add: what somebody else wrote stays.

It is plain Markdown. It needs no service, no account and no tool of ours.

## Use it

**In one repository:** copy [`rule.md`](rule.md) into its `AGENTS.md`. If there is a `CLAUDE.md` beside it, that needs the line `@AGENTS.md`. That is all.

**In many at once:** take the text in [`prompt.md`](prompt.md), put your repositories in place of `{repositories}`, one per line, and their owners in place of `{owners}`. Give it once to one agent on your computer. It opens a pull request with the rule in each repository and merges nothing. It also adds the rule to your own instructions on that computer, such as `~/.claude/CLAUDE.md`, so that it holds in new repositories too.

**In your own skills and workflows:** see [`INTEGRATE.md`](INTEGRATE.md).

## What is here

- [`rule.md`](rule.md): the rule for agents, for one repository
- [`prompt.md`](prompt.md): the same rule with the steps for many repositories
- [`INTEGRATE.md`](INTEGRATE.md): how to build the format into your own skills, workflows and programs
- [`SPEC.md`](SPEC.md): the format, for those who write a program that reads or writes it
- [`examples/`](examples/README.md): texts and what a program reads in them, to test a reader with

## What it is not

It says only what another program has to be able to read. How to write a good ticket, how to review and when to merge is up to each team.

## What else there is

[issue-spec](https://github.com/higress-group/issue-spec) comes closest: it also puts questions and answers on GitHub issues, as part of a way of working with proposals and designs, and with a program of its own that writes them. [Linear](https://linear.app/developers/agent-interaction) has plans and questions of agents inside its product. [Beads](https://github.com/gastownhall/beads) is a memory and a list of tasks for agents. [Agent Work Record](https://github.com/Background-Craft/agent-work-record) and [Agent Trace](https://agent-trace.dev) look at the work afterwards: who allowed and accepted it, and which code came from an agent.

Agent Reporting is only the form of what people read and answer during the work. It can stand beside any of them.

## Licence

[MIT](LICENSE)
