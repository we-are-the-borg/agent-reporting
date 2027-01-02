# Agent Reporting

A convention for how coding agents report their work on tickets and pull requests. Markdown, examples to test a reader with, and no program.

- `SPEC.md` is the format, `rule.md` the rule for agents. `prompt.md` holds the rule word for word, below the steps for many repositories. A change to one goes into the others in the same pull request; the README's examples, `examples/` and `INTEGRATE.md` follow. `./check.sh` must pass.
- Nothing here depends on one plugin, tool or way of working. Those that use the format are named in `INTEGRATE.md` as examples.
- The spec says only what another program has to be able to read. How a team works does not belong here.
- This repository is public. Examples are invented; nothing from a private repository goes in, neither names nor texts nor pictures.
- Everything is in English, in plain words.
- Never commit to `main`: branch, pull request, squash merge.
- Consumers: the skill `ticket-notes` in `grmlin/agent-skills`. Tell its maintainer when the format changes.
