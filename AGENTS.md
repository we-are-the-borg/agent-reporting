# Agent Reporting

A convention for how coding agents report their work on tickets and pull requests. Markdown only, no code yet.

- `SPEC.md` is the format. `prompt.md` is the text for agents. A change to one goes into the other in the same pull request; the README's overview follows.
- The spec says only what another program has to be able to read. How a team works does not belong here.
- This repository is public. Examples are invented; nothing from a private repository goes in, neither names nor texts nor pictures.
- Everything is in English, in plain words.
- Never commit to `main`: branch, pull request, squash merge.
- Consumers: the skill `ticket-notes` in `grmlin/agent-skills`. Tell its maintainer when the format changes.
