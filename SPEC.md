# The format, version 1.0 (draft)

What agents write on tickets and pull requests, and how a program reads it. [`examples/`](examples/README.md) has cases to test a reader with. *Ticket* means an issue on GitHub or GitLab or a ticket in another tracker, *pull request* also a merge request, *user* the person the agent works for.

## Two principles

**Agents write in a fixed form, people write as they like.** A person answers where and how it suits them. The agent reads it and writes it down in the fixed form. Programs evaluate only the fixed form. They show a free comment below an open question, but do not count it as an answer.

**Agents add, they never destroy.** An agent changes only the plan of the branch it works on and the blocks in that branch's pull request; the one exception is ticking an item that the user says they tried. It reads them again right before a change and changes single lines. What others wrote or ticked stays, and so does a template. A changed decision is a new answer; the old one stays. This is a duty of the agent, not a guarantee: when two change the same text in the same second, the later one wins.

## Blocks

- A block begins with one of the headings `## Plan`, `## Question`, `## Answer`, `## New`, `## Try`, word for word and always in English. The text may be in any language.
- A heading is a line that begins with `#` or `##` and a space. A line underlined with `---` or `===` is none.
- A block ends at the next heading, or at the end of the text. `###` still belongs to it.
- Inside a code block, a quote or an HTML comment nothing counts: no heading, no field, no list item. An HTML comment is not part of the text either.
- A list item may also begin with `*` or `+`, be indented, and have `[X]` for done.
- If a heading stands twice in one text, the first one counts. Only `## Answer` may stand there several times, each with its own fields, and all of them count.
- Lines at the end in which a tool names itself ("Generated with …") or that hold only a link to its session are not part of the text.
- A block is understandable without the chat. In a public repository it holds nothing private from there.
- Only the agent's main session writes blocks, never a subagent.
- Without a ticket, plan, questions and answers go on the pull request as comments. A pull request that belongs to a ticket links it in the way the forge offers, also in another repository.
- Plans, questions and answers count only from accounts that may write to the repository that holds the text, also when that is one for tickets alone. In a public one anybody could write them otherwise. `## New` and `## Try` count in every pull request.

## Fields

Fields are the lines `Name: value` directly below the heading. A name is one word of the letters A to Z that begins with a capital, then a colon, then a space or the end of the line. The first field has a name from the table; empty lines before it do not matter. The fields end at the first empty line, or at the first line that does not have this form. After that everything is text, also a line such as `Note: …`.

| Field | In | Value |
|---|---|---|
| `By:` | all | the agent, with a link to its session if there is one: `[Claude Code](<link>)` or `Codex` |
| `Branch:` | Plan | the branch; in another repository `owner/name:branch` |
| `Blocked:` | Plan | why nothing goes on; only while it is so |
| `Recommended:` | Question | the letter of an option |
| `To:` | Answer | a link to the question, or to the pull request whose `## Try` it is about |
| `Choice:` | Answer | the letter of the chosen option |
| `Result:` | Answer | `works` or `fails`, about something to try |
| `Withdrawn:` | Answer | why the question no longer matters |
| `From:` | Answer | `chat`, or a link to the comment in which the person said it |
| `Replaces:` | Plan, Answer | a link to the plan, or to the decision without a question, that no longer counts |

- Names are in English, word for word. A link is written as `[word](<link>)`, so that the text stays readable. A bare link is valid too.
- A field that does not apply is left out. One without a value counts as missing. If one stands twice, the first counts.
- Among the fields, a name that is not in the table or does not belong in this block does not end them. A program shows the line as text and reads on. So a later version can add a field.

**`By:` is on everything an agent writes.** An ordinary comment without a block has it as its first line. In a pull request the one below `## New` also holds for `## Try`. It names who worked on the block last, never a computer, a user name or a path. Without it, the origin is unknown, and an answer does not count.

## Who wrote it, and who decided

Three things that a program keeps apart:

| | Where it comes from |
|---|---|
| **Account** that published the text | the forge |
| **Origin**, the agent or program that wrote it | `By:` |
| **Person** who decided | `From:` and the text |

None follows from another. Agents often write under a person's account, so the account proves neither who wrote nor who decided, and `By:` and `From:` are statements, not proof. With `From: chat` the person is known only if the text names them. With a link, a program shows the account of that comment, as an account. What is not known stays unknown, and a program says so.

## `## Plan`

A comment, written when work begins.

```markdown
## Plan
By: [Claude Code](https://example.com/session/1)
Branch: fix/export
Blocked: no access to the test server

The export finishes in seconds, also with many customers.

- [x] Measure where the time goes
- [ ] Read the customers in one query
- [ ] Review, merge
```

- The text before the steps says what will be different. The steps are list items, `- [ ]` open and `- [x]` done.
- A plan belongs to its branch. Whoever works on the branch continues it, or writes a new one with `Replaces:` if they cannot edit it. A plan written before the branch exists names the planned one, or gets the line later. Without a branch it belongs to the one in `By:`.
- If there are several for one branch, only the one created last can count. A branch name that is used again after the work is done gets a new plan.
- A plan that another one replaces no longer counts, nor does its `Blocked:`. No earlier one takes its place.

## `## Question`

A comment of its own for each question.

```markdown
## Question
By: [Claude Code](https://example.com/session/1)
Recommended: A

Should the export also hold archived customers?

- **A**: no. The list stays short, and archived ones have an export of their own.
- **B**: yes, with a column that says so.
```

- Options are list items `- **A**: …`, each with one capital letter. The text before them is the question, text after them belongs below them.
- Without options it is an open question.
- It is open until an `## Answer` that counts names it in `To:` and decides or withdraws it. After that it stays settled, also when a later answer replaces the first.

## `## Answer`

A comment where the question stands, or on the pull request when it is about something to try.

```markdown
## Answer
By: [Codex](https://example.com/session/2)
To: [question](https://example.com/tickets/12#comment-3)
Choice: A
From: [comment](https://example.com/tickets/12#comment-4)

Leave them out, but show how many were left out.
```

- **Only a clear decision is written down.** "I would probably take A" leaves the question open, and the agent asks again. An answer that puts the decision off is none.
- The agent may take over a free comment if it comes from someone who may decide and nothing suggests that an agent wrote it. In doubt it asks.
- The text says what the person said. A program shows it wherever it shows the choice, because it may hold a condition. If it changes the option itself, `Choice:` is left out.
- One `## Answer` per question. Several go into one comment, so that they arrive together. An answer stands where its question stands; a set for several tickets is one comment on each.
- With several answers to one question, the one created last counts, within one comment the one furthest down. Answers that do not count, such as those without `By:`, are left out first. Whoever changes an answer names the question in `To:` again.
- Without `To:` it is a decision nobody had asked for. It is written down if it changes what is built, and needs `Replaces:` when it changes an earlier one. It stands alone in its comment, so that a link leads to it.
- Before writing, the agent looks at the answer that counts now. If it says the same already, no new one is needed. If the user goes back to an earlier decision, that is a new answer.
- A program in which a person answers writes this form itself, with its own name in `By:`.

**A question that no longer matters** is closed by an `## Answer` with `Withdrawn:`. The question itself stays as it is.

```markdown
## Answer
By: [Codex](https://example.com/session/2)
To: [question](https://example.com/tickets/12#comment-3)
Withdrawn: archived customers are deleted now, so there are none to export
```

It is never a way to decide in the user's place: with `Withdrawn:` an answer decides nothing, whatever else stands in it. One that decides wins over it, whichever came first.

**Feedback on something to try** is an `## Answer` with a link to the pull request in `To:`.

```markdown
## Answer
By: [Codex](https://example.com/session/2)
To: [pull request](https://example.com/pulls/15)
Result: fails
From: chat

> Settings, Export: does the file open in your spreadsheet?

It opens, but the umlauts are broken.
```

- If it is about one item, the text begins with a quote of it, word for word, in one line. Without a quote it is about the pull request as a whole.
- Feedback that covers several pull requests is one `## Answer` on each. If it is unclear which one is meant, the agent asks.
- `Result:` is left out when there is no clear verdict.
- Feedback counts under the same conditions as any answer. Of several results for the same item, or for the pull request as a whole, the last one counts, in the same order as for answers.
- A result is about the state that was tried. If that was not the newest one, the text says which. After a later push the result stays, and a program says that there are newer commits. It neither drops the result nor carries it over to them.

An answer never replaces the user's yes in the chat before something is deleted, installed, paid for, published or merged at a risk.

## `## New` and `## Try`

In the description of a pull request, at the start where no template says otherwise.

```markdown
## New
By: [Claude Code](https://example.com/session/1)

The export finishes in two seconds instead of a minute.

## Try
- [ ] Settings, Export: does the file open in your spreadsheet?

## Notes
…
```

- `## Try` holds only what the user has to judge themselves. All its items `- [ ]` and `- [x]` are things to try. Whatever else the description needs comes below a heading of its own.
- Items differ in their words, so that a quote fits only one.
- `none` as the only word, in capital or small letters, means nothing to try.
- A tick means tried, not that it worked. The user ticks an item, or the agent when the user said that they tried it, also after the merge.
- After a fix the agent adds a new item that says what to try again. The old one stays.
- Both blocks belong to the branch. Whoever works on it keeps them up to date.

## When a block does not follow the form

A program drops nothing in silence:

| Case | What it does |
|---|---|
| A block other than `## Answer` stands twice in one text | shows the second one too and says that it does not count |
| `By:` is missing | says that the origin is unknown. An answer does not count, the other blocks are read as usual |
| It cannot be found out whether the account may write | shows the text and says so, and it does not count |
| `## Try` has text, but no items and not `none` | shows the text as it is and says that the list is missing |
| `## Try` is missing or empty | says that nothing is known about what to try |
| `Choice:` or `Recommended:` names no option of the question | treats it as missing and shows the text |
| An answer to a question has no text, no valid `Choice:` and no `Withdrawn:` | shows it, and it does not count |
| `Withdrawn:` stands in an answer without a question | shows it, and it decides nothing |
| `Result:` has another value, or stands in an answer that is not about a pull request | treats `Result:` as missing and shows the text |
| A quote fits no item to try, or several | shows the feedback with the pull request; its result counts for no item, and not for the pull request as a whole |
| `To:` leads nowhere | shows the answer with the link, and it does not count |
| `Replaces:` leads nowhere, to an answer to a question, or to a comment with several answers | shows the block as if the field were missing, with the link |

## The rule in a repository

[`rule.md`](rule.md) is the rule for agents. It stands in `AGENTS.md` between two markers:

```markdown
<!-- agent-reporting 1.0 -->
…
<!-- /agent-reporting -->
```

The two numbers are the version of the format. A program can read from them whether a repository has the rule and whether it is up to date. The markers `agent-reporting 1` and `ticket-notes` are those of drafts and count as older. Texts below an older rule are read as usual.

- The second number goes up when something is added that older programs can skip, the first when they would read something wrongly.
- A release of this repository has three numbers, such as `v1.0.0`. The first two are those of the format. The third is for wording and examples, and never asks for a new copy of the rule.
- What holds for a text is the version in the repository that holds it. Without a marker, a program reads by the version it follows.
- With a higher second number a program reads on as usual. With a higher first number, or a marker it cannot read, it shows the blocks as text and says that it does not know this version. It then counts nothing as a decision or a result, and writes no blocks there.

## The text for many repositories

[`prompt.md`](prompt.md) holds the same rule and sets it up in many repositories at once. It has two places that a person or a program fills in:

- `{repositories}`: the repositories to set up, one per line, `owner/name`
- `{owners}`: the owners of all repositories the rule shall hold for, not only of those in this text, joined with commas. The rule also goes into the agent's own instructions on that computer, and a shorter list would narrow it there
