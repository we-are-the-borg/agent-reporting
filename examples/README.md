# Examples to test a reader with

One folder per case: the texts as Markdown, and `case.json` with where they stand and what a program reads in them. All of it is invented. When an example and [`SPEC.md`](../SPEC.md) differ, the spec is right, and the example is a bug.

`expected` holds only what the case is about. What it does not name is not tested. An empty list means that there is none, `null` that it is missing or unknown. The names in the JSON are those of the examples; a program may call them what it likes.

## Where the texts stand

| Name | Meaning |
|---|---|
| `version` | the version in the marker of the repository |
| `texts` | the texts, oldest first: `file`, `link`, `in` (`comment` or `description` of a pull request), `account` that published it, `mayWrite` whether that account may write to the repository, `created` |
| `pushed` | when the last commits came, by pull request |

## What a program reads

| Name | Meaning |
|---|---|
| `plans` | `link`, `counts`, `by`, `branch`, `blocked`, `text` before the steps, `steps` with `text` and `done` |
| `questions` | `link`, `state` (`open`, `answered`, `withdrawn`), `text` before the options, `options`, `recommended`, `withdrawn` with the reason, `unknown` with the fields that are not in the table |
| `answer` | the one that counts for the question: `link`, `by`, `choice`, `from` (`chat` or the link), `text` |
| `decisions` | answers without a question: `link`, `counts`, `text` |
| `pulls` | `link`, `new`, `try` (`items`, `none`, `no list`, `unknown`), `items`, `result` for the pull request as a whole, `feedback` |
| `items` | `text`, `tried`, `result` (`works`, `fails`), `newerCommits` whether commits came after the result |
| `feedback` | every answer on the pull request, in order: `link`, `item` it is about, `result`, `text` without the quote |
| `shown` | what is shown and does not count: `link`, `why` (`origin unknown`, `may not write`, `stands twice`, `says nothing`, `unknown version`) |
