# The format, version 1 (draft)

What agents write on tickets and pull requests, and how a program reads it. *Ticket* means an issue on GitHub or GitLab or a ticket in another tracker, *pull request* also a merge request, *user* the person the agent works for.

## For all blocks

- A block begins with its heading, at the start of a line and word for word. Headings stay in English, the text below them may be in any language. A heading inside a code block does not count.
- Only the agent's main session writes blocks, never a subagent.
- Plans, questions and answers count only from people who may write to the repository. In a public one anybody could write them otherwise.
- Lines at the end that name the tool and the session are not part of the text.
- A block is understandable without the chat.

## `## Plan`

A comment on the ticket, written when work begins.

```markdown
## Plan
The export finishes in seconds, also with many customers.

- [x] Measure where the time goes
- [ ] Read the customers in one query
- [ ] Review, merge

<link to the session, if there is one>
```

- The first sentence says what will be different. Three to seven steps follow as list items, `- [ ]` open and `- [x]` done.
- Text below the steps belongs to the plan, such as the branch, where the work goes on or what blocks it.
- The plan ends with the link to the session, if there is one. It tells who works on it.
- The agent keeps this one comment current. If there are several, the last one counts.

## `## Question`

A comment on the ticket, one per question.

```markdown
## Question
Should the export also hold archived customers?

- **A** (recommended): no. The list stays short, and archived ones have an export of their own.
- **B**: yes, with a column that says so.
```

- The text before the options is the question, text after them belongs below them.
- Without options it is an open question.

## `## Answer`

A comment on the ticket, or on the pull request when it is about something to try.

```markdown
## Answer
A. To: <link to the question>

Given in the chat.
```

- The letter of an option with a full stop at the start, `A.`, is the chosen option. Anything else is an answer in the user's own words, also when it begins with a letter: "A short list is enough".
- "To:" with a link names the question, or the pull request whose `## Try` it is about. Without it, it is a decision the user made without being asked.
- With several answers to one question, the last one counts.
- An agent writes an answer only when the user gave it, and then adds "Given in the chat".

An answer on a ticket can settle a question or approve a plan. It never replaces the user's yes in the chat before something is deleted, installed, paid for, published or merged at a risk: agents often write under the user's own account, so nobody can tell from the ticket who wrote it.

## `## New` and `## Try`

The start of a pull request's description.

```markdown
## New
The export finishes in two seconds instead of a minute.

## Try
- [ ] Settings, Export: does the file open in your spreadsheet?
```

- `## New` goes up to the next heading.
- `## Try` holds only what the user has to judge themselves, as list items `- [ ]`, or `- [x]` once done. The list ends at the first other text, which belongs to the description. `none` means nothing to try.
- The description ends with the link to the session, if there is one.

## The rule in a repository

The rule for agents stands in `AGENTS.md` between two markers:

```markdown
<!-- ticket-notes 1 -->
…
<!-- /ticket-notes -->
```

The number is the version of the format. It goes up when agents have to write something differently. A program can read from it whether a repository has the rule and whether it is up to date. The markers still have this project's first name; see the issues.

## The text for agents

[`prompt.md`](prompt.md) has two places that a person or a program fills in:

- `{repositories}`: the repositories to set up, one per line, `owner/name`
- `{owners}`: the owners of all repositories the rule shall hold for, not only of those in this text, joined with commas. The rule also goes into the agent's own instructions on that computer, and a shorter list would narrow it there
