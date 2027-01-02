# Examples to test a reader with

One folder per case: the texts as Markdown, and `case.json` with where they stand and what a program reads in them. All of it is invented. When an example and [`SPEC.md`](../SPEC.md) differ, the spec is right, and the example is a bug.

`expected` holds only what the case is about. A list in it is complete; a name that is left out is not tested. An empty list means that there is none, `null` that it is missing, empty or unknown. The names in the JSON are those of the examples; a program may call them what it likes.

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
| `questions` | `link`, `state` (`open`, `answered`, `withdrawn`), `by`, `text` before the options, `options` as text by letter, `recommended`, `answer`, `withdrawn` with the reason if that is what closed it, `unknown` with the fields that are not in the table, as value by name |
| `answer` | the one that decides the question: `link`, `by`, `choice`, `from` (`chat` or the link), `text` |
| `decisions` | answers without a question: `link`, `counts`, `text` |
| `pulls` | `link`, `new` as text, `try` (`items`, `none`, `no list`, `unknown`), `items`, `result` for the pull request as a whole, `feedback` |
| `items` | `text`, `tried`, `result` (`works`, `fails`), `newerCommits` whether commits came after the result |
| `feedback` | every answer that counts and has the pull request in `To:`, in order: `link`, `item` it is about or `null`, `result` (`works`, `fails` or `null`), also when it counts for no item, `text` without the quote |
| `shown` | what is shown and does not count because it does not follow the form: `link`, `why` (`origin unknown`, `may not write`, `stands twice`, `says nothing`, `leads nowhere`, `wrong place`, `unknown version`). What was only replaced or overtaken is not in it |
