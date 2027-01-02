# Use it in your own skills, workflows and programs

The format does not depend on a plugin or a way of working. Take it, and keep your own process. Version 1.0 is still a draft and can change.

## Your agents have skills or commands of their own

**The simple way: change nothing in them.** Put [`rule.md`](rule.md) into the repository's `AGENTS.md`. It holds for everything an agent does there, also when one of your skills runs. If there is a `CLAUDE.md` beside it, that needs the line `@AGENTS.md`.

If a skill already says how to write plans, questions or pull requests, take that part out of it and refer to the rule. Two forms in one repository confuse agents and programs.

**Or build it into a skill,** for example when you cannot change `AGENTS.md`:

1. Copy the text between the markers in `rule.md` into your skill, word for word and with the markers. They show later which version it is.
2. Point to it at the moments when it matters:

| When your workflow | the agent |
|---|---|
| picks up a ticket | reads what is there, then writes or continues `## Plan` |
| finishes a step | ticks it off |
| needs a decision | writes `## Question`, and goes on with what does not depend on it |
| gets an answer, wherever | writes `## Answer` |
| finds that a question no longer matters | writes `## Answer` with `Withdrawn:` |
| hears how something to try went | writes `## Answer` with `Result:` on the pull request |
| opens or updates a pull request | writes or updates `## New` and `## Try` |
| cannot go on | sets `Blocked:` |
| stops | checks that all of it is up to date |

3. Use it in one place per repository, in `AGENTS.md` or in the skill. A skill works only where it is installed and called; a cloud session or another tool may not have it. Programs look for the rule in `AGENTS.md` and do not see that a skill has it.

## What you may add, and what not

- **Add freely:** when a plan needs approval, who reviews, how pictures are attached, the language, further headings such as `## Notes`. They come after the blocks, because a heading ends a block. Inside one, use `###`.
- **Leave as it is:** the five headings, the names of the fields and what they mean. Otherwise programs no longer find them.
- **A field of your own** is possible: one word with a capital letter, below the known ones. Programs show it as text. A later version may give the same name a meaning.
- Is something missing for your case? Open an [issue](https://github.com/we-are-the-borg/agent-reporting/issues) before you change the form.

## You write a program that reads or writes it

[`SPEC.md`](SPEC.md) says what counts, and what to do with a block that does not follow the form. [`examples/`](examples/README.md) holds texts and what a program should read in them.

## Say that you follow it

One line in your README is enough: "Follows [Agent Reporting](https://github.com/we-are-the-borg/agent-reporting), version 1.0 (draft)." You may copy the texts, see the [licence](LICENSE).

## Who uses it

- [grmlin/agent-skills](https://github.com/grmlin/agent-skills), a personal plugin: an example of a skill built on the format. It follows the rule in a repository's `AGENTS.md`.

Yours is missing? Add a line by pull request.
